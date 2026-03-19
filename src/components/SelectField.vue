<script setup lang="ts">
defineProps<{
  modelValue: string
  label: string
  options: string[]
  required?: boolean
}>()

const emit = defineEmits<{
  'update:modelValue': [value: string]
  enter: []
}>()

const handleKeydown = (e: KeyboardEvent) => {
  if (e.key === 'Enter') {
    e.preventDefault()
    emit('enter')
  }
}
</script>

<template>
  <div class="mb-4">
    <label :for="label" class="block text-sm font-semibold text-slate-700 mb-2">
      {{ label }} {{ required ? '*' : '' }}
    </label>
    <select
      :id="label"
      :value="modelValue"
      @change="$emit('update:modelValue', ($event.target as HTMLSelectElement).value)"
      @keydown="handleKeydown"
      class="w-full px-4 py-2 border border-slate-300 rounded-md focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none bg-white"
    >
      <option v-for="opt in options" :key="opt" :value="opt">{{ opt }}</option>
    </select>
  </div>
</template>
