// import { config } from 'dotenv';
import ENV from './env';
import * as CMS from 'microcms-js-sdk';

const client = CMS.createClient({
  serviceDomain: ENV.MICROCMS_SERVICE_DOMAIN,
  apiKey: ENV.MICROCMS_API_KEY,
});

async function main() {
  const tags = await client.get({
    endpoint: 'tag',
  });

  console.log({ tags });
}

main();
