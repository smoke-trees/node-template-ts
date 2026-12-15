import { config } from 'dotenv'
import path from 'path'

// quiet: dotenv >= 17 logs every load unless told not to
config({ quiet: true })

config({ path: path.resolve(process.cwd(), '.env.local'), quiet: true })

if (process.env.NODE_ENV?.toLowerCase() === 'production') {
	config({ path: path.resolve(process.cwd(), '.env.production'), quiet: true })
}

if (process.env.NODE_ENV?.toLowerCase() === 'ci' || process.env.CI?.toLowerCase() === 'true') {
	config({ path: path.resolve(process.cwd(), '.env.test'), quiet: true })
}
