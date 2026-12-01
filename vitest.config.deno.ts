import { defineConfig } from "vitest/config";

export default defineConfig({
  test: {
    include: ["tests/deno/**/*.test.ts"],
    testTimeout: 30000,
    hookTimeout: 30000,
    server: {
      deps: {
        // Vite strips the `node:` prefix and newer Deno no longer resolves bare `sqlite` - load the driver natively
        external: [/mod\.ts$/],
      },
    },
  },
  resolve: {
    alias: {
      // Path alias for Drizzle's shared tests
      "~": new URL("./tests/deno", import.meta.url).pathname,
    },
  },
});
