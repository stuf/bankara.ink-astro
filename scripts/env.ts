import * as dotenv from 'dotenv';
import * as z from 'zod';

declare global {
  namespace NodeJS {
    interface ProcessEnv {
      MICROCMS_API_KEY: string;
      MICROCMS_SERVICE_DOMAIN: string;
    }
  }
}

const { parsed } = dotenv.config({
  path: '.env.local',
  debug: true,
});

const envSchema = z.object({
  MICROCMS_API_KEY: z.string(),
  MICROCMS_SERVICE_DOMAIN: z.string(),
});

const res = envSchema.parse(parsed);

export default res;
