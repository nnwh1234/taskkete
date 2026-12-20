import { createClient } from '@supabase/supabase-js'

export function useSupabase() {
    const config = useRuntimeConfig()
    console.log(config)
    return createClient(config.public.supabaseUrl, config.public.supabasePublishableKey)
}