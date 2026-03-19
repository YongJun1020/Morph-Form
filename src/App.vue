<script setup lang="ts">
import { ref, onMounted, watch } from 'vue'
import InputField from './components/InputField.vue'
import SelectField from './components/SelectField.vue'
import TransactionTable from './components/TransactionTable.vue'

interface Transaction {
  id: number
  amount: number
  currency: string
  date: string
  description: string
  created_at: string
}

interface FieldErrors {
  amount: string
  date: string
}

const amount = ref('')
const currency = ref('MYR')
const date = ref('')
const description = ref('')
const transactions = ref<Transaction[]>([])
const loading = ref(false)
const errors = ref<FieldErrors>({ amount: '', date: '' })

const amountRef = ref<InstanceType<typeof InputField> | null>(null)
const currencyRef = ref<InstanceType<typeof SelectField> | null>(null)
const dateRef = ref<InstanceType<typeof InputField> | null>(null)
const descriptionRef = ref<InstanceType<typeof InputField> | null>(null)

const fields = [amountRef, currencyRef, dateRef, descriptionRef]

const focusNext = (currentIndex: number) => {
  const nextIndex = currentIndex + 1
  if (nextIndex < fields.length) {
    const nextField = fields[nextIndex]
    if (nextField?.value) {
      const input = nextField.value.$el.querySelector('input, select, textarea') as HTMLElement
      input?.focus()
    }
  } else {
    submitForm()
  }
}

const currencies = ['USD', 'EUR', 'GBP', 'JPY', 'CAD', 'AUD', 'CHF', 'CNY', 'MYR']

const fetchTransactions = async () => {
  try {
    const res = await fetch('/api?action=list')
    const data = await res.json()
    transactions.value = data
  } catch {
    errors.value.amount = 'Failed to load transactions'
  }
}

const validate = (): boolean => {
  errors.value = { amount: '', date: '' }
  let isValid = true

  if (!amount.value.trim()) {
    errors.value.amount = 'Amount is required'
    isValid = false
  }

  if (!date.value) {
    errors.value.date = 'Date is required'
    isValid = false
  }

  return isValid
}

const submitForm = async () => {
  if (!validate()) {
    return
  }

  loading.value = true

  try {
    const res = await fetch('/api?action=save', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        amount: parseFloat(amount.value),
        currency: currency.value,
        date: date.value,
        description: description.value,
      }),
    })

    if (!res.ok) throw new Error('Failed to save')

    amount.value = ''
    currency.value = 'MYR'
    date.value = ''
    description.value = ''
    await fetchTransactions()
  } catch {
    errors.value.amount = 'Failed to save transaction'
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  fetchTransactions()
})

watch(amount, (newVal) => {
  if (newVal) {
    const regex = /^\d*\.?\d{0,2}$/
    if (regex.test(newVal)) {
      errors.value.amount = ''
    }
  }
})
</script>

<template>
  <div class="min-h-screen bg-slate-100 text-slate-800 p-8">
    <div class="max-w-4xl mx-auto">
      <h1 class="text-3xl font-bold text-slate-900 mb-6">Morph Form</h1>

      <form @submit.prevent="submitForm" class="bg-white p-6 rounded-lg shadow-md mb-8">
        <InputField
          ref="amountRef"
          v-model="amount"
          label="Amount"
          type="number"
          placeholder="Enter amount"
          step="0.01"
          min="0"
          :max-decimals="2"
          :error="errors.amount"
          @invalid="errors.amount = $event"
          @enter="focusNext(0)"
        />
        <SelectField
          ref="currencyRef"
          v-model="currency"
          label="Currency"
          :options="currencies"
          required
          @enter="focusNext(1)"
        />
        <InputField
          ref="dateRef"
          v-model="date"
          label="Date"
          type="date"
          :error="errors.date"
          @enter="focusNext(2)"
        />
        <InputField
          ref="descriptionRef"
          v-model="description"
          label="Description"
          placeholder="Optional description"
          textarea
          rows="3"
          @enter="focusNext(3)"
        />

        <button
          type="submit"
          :disabled="loading"
          class="bg-emerald-600 text-white px-6 py-3 rounded-md font-medium hover:bg-emerald-700 disabled:opacity-60 disabled:cursor-not-allowed transition-colors"
        >
          {{ loading ? 'Saving...' : 'Submit' }}
        </button>
      </form>

      <h2 class="text-2xl font-bold text-slate-900 mb-4">Transactions</h2>
      <TransactionTable :transactions="transactions" />
    </div>
  </div>
</template>
