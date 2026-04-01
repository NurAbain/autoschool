<template>
  <div>
    <h2>Добро пожаловать в AutoSchool</h2>
    <p v-if="status">API статус: {{ status }}</p>
    <p v-else>Загрузка...</p>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'

const status = ref('')

onMounted(async () => {
  try {
    const res = await fetch('/api/health')
    const data = await res.json()
    status.value = data.status
  } catch {
    status.value = 'недоступен'
  }
})
</script>
