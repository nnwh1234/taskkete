<script setup lang="ts">
const { data } = await useFetch('/api/hello')
definePageMeta({
  middleware: ['authenticated'],
})

const { user, clear: clearSession } = useUserSession()

async function logout () {
  await clearSession()
  await navigateTo('/login')
}

</script>

<template>
  <pre>{{ data }}</pre>
  <div>
    <h1>Welcome {{ user.email }} </h1>
    <button @click="logout">
      Logout
    </button>
  </div>
</template>