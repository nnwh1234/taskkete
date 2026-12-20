<script setup lang="ts">
const supabase = useSupabase()

</script>

<template>
<AppSidebar>
  <NuxtPage />
</AppSidebar>
  <!--
  <p v-if="error">Error loading instruments: {{ error.message }}</p>
  <ul v-else>
    <li v-for="instrument in instruments" :key="instrument.id">{{ instrument.name }}</li>
  </ul>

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
  -->

</template>
