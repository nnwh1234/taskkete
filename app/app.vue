<script setup lang="ts">
const supabase = useSupabase()
const instruments = ref([])
const error = ref(null)
async function getInstruments() {
  const { data, error: fetchError } = await supabase.from('instruments').select()
  if (fetchError) {
    error.value = fetchError
    return
  }
  instruments.value = data
}
onMounted(() => {
  getInstruments()
})
</script>

<template>
  <NuxtLayout>
    <NuxtPage />
  </NuxtLayout>
  <p v-if="error">Error loading instruments: {{ error.message }}</p>
  <ul v-else>
    <li v-for="instrument in instruments" :key="instrument.id">{{ instrument.name }}</li>
  </ul>
</template>
