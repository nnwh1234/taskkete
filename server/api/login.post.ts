import { z } from 'zod'
import { createClient } from '@supabase/supabase-js'

const supabase = createClient(process.env.SUPABASE_URL!, process.env.SUPABASE_PUBLISHABLE_KEY!)

const bodySchema = z.object({
    email: z.email(),
    password: z.string().min(8),
})

export default defineEventHandler(async (event) => {
    const { email, password } = await readValidatedBody(event, bodySchema.parse)

    //console.log(email, password)

    const { data, error } = await supabase.auth.signInWithPassword({
        email: email,
        password: password,
    })

    if (!error) {
        await setUserSession(event, {
            user: {
                email: email,
            },
        })
        return {}
    }
    //console.log('data',data)
    //console.log('error',error)
    if (error?.message === "Invalid login credentials") {
        throw createError({
            status: 401,
            message: 'Bad credentials',
        })
    }

})