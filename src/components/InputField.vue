<script setup lang="ts">
import { ref, watch } from 'vue'

const props = defineProps<{
  modelValue: string
  label: string
  type?: string
  placeholder?: string
  required?: boolean
  step?: string
  min?: string
  textarea?: boolean
  rows?: string
  maxDecimals?: number
  error?: string
}>()

const emit = defineEmits<{
  'update:modelValue': [value: string]
  invalid: [message: string]
  enter: []
}>()

const handleKeydown = (e: KeyboardEvent) => {
  if (props.textarea && !e.shiftKey) return
  if (e.key === 'Enter') {
    e.preventDefault()
    emit('enter')
  }
}

const inputRef = ref<HTMLInputElement | null>(null)
const lastValidValue = ref(props.modelValue)

const handleInput = (e: Event) => {
  const target = e.target as HTMLInputElement
  let value = target.value

  if (props.maxDecimals !== undefined) {
    const regex = new RegExp(`^\\d*\\.?\\d{0,${props.maxDecimals}}$`)
    if (!regex.test(value)) {
      target.value = lastValidValue.value
      emit('invalid', `Maximum ${props.maxDecimals} decimal places allowed`)
      return
    }
  }

  lastValidValue.value = value
  emit('update:modelValue', value)
}

watch(
  () => props.modelValue,
  (newVal) => {
    if (props.maxDecimals !== undefined) {
      const regex = new RegExp(`^\\d*\\.?\\d{0,${props.maxDecimals}}$`)
      if (regex.test(newVal)) {
        lastValidValue.value = newVal
      }
    }
  },
)
</script>

<template>
  <div class="mb-4">
    <label :for="label" class="block text-sm font-semibold text-slate-700 mb-2">
      {{ label }} {{ required ? '*' : '' }}
    </label>
    <textarea
      v-if="textarea"
      :id="label"
      :value="modelValue"
      @input="$emit('update:modelValue', ($event.target as HTMLTextAreaElement).value)"
      @keydown="handleKeydown"
      :placeholder="placeholder"
      :rows="rows"
      class="w-full px-4 py-2 border border-slate-300 rounded-md focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none resize-none"
    />
    <input
      v-else
      ref="inputRef"
      :id="label"
      :type="type || 'text'"
      :value="modelValue"
      @input="handleInput"
      @keydown="handleKeydown"
      :placeholder="placeholder"
      :required="required"
      :step="step"
      :min="min"
      class="w-full px-4 py-2 border border-slate-300 rounded-md focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none"
    />
    <p v-if="error" class="text-red-600 text-sm mt-1">{{ error }}</p>
  </div>
</template>
