<script setup lang="ts">
interface Transaction {
  id: number
  amount: number
  currency: string
  date: string
  description: string
  created_at: string
}

defineProps<{
  transactions: Transaction[]
}>()

const currencyLocales: Record<string, string> = {
  MYR: 'ms-MY',
}

const formatCurrency = (amount: number, currency: string) => {
  const locale = currencyLocales[currency] || 'en-US'
  return new Intl.NumberFormat(locale, {
    style: 'currency',
    currency,
  }).format(amount)
}

const formatDate = (dateStr: string) => {
  return new Date(dateStr).toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'short',
    day: 'numeric',
  })
}
</script>

<template>
  <div v-if="transactions.length" class="bg-white rounded-lg shadow-md overflow-hidden">
    <table class="w-full">
      <thead class="bg-slate-50">
        <tr>
          <th class="px-4 py-3 text-left text-sm font-semibold text-slate-700">Amount</th>
          <th class="px-4 py-3 text-left text-sm font-semibold text-slate-700">Currency</th>
          <th class="px-4 py-3 text-left text-sm font-semibold text-slate-700">Date</th>
          <th class="px-4 py-3 text-left text-sm font-semibold text-slate-700">Description</th>
          <th class="px-4 py-3 text-left text-sm font-semibold text-slate-700">Created</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="t in transactions" :key="t.id" class="border-t border-slate-200">
          <td class="px-4 py-3 text-slate-800">{{ formatCurrency(t.amount, t.currency) }}</td>
          <td class="px-4 py-3 text-slate-600">{{ t.currency }}</td>
          <td class="px-4 py-3 text-slate-600">{{ formatDate(t.date) }}</td>
          <td class="px-4 py-3 text-slate-600">{{ t.description || '-' }}</td>
          <td class="px-4 py-3 text-slate-600">{{ formatDate(t.created_at) }}</td>
        </tr>
      </tbody>
    </table>
  </div>
  <p v-else class="text-slate-500 italic">No transactions yet</p>
</template>
