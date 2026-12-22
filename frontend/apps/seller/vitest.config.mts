import { fileURLToPath } from "node:url";
import react from "@vitejs/plugin-react";
import { defineConfig, mergeConfig } from "vitest/config";
import baseConfig from "../../shared/configs/vitest/base.config.ts";

export default mergeConfig(
  baseConfig,
  defineConfig({
    plugins: [react()],

    resolve: {
      alias: {
        "@": fileURLToPath(new URL("./src", import.meta.url)),
      },
    },

    test: {
      name: "seller",
      include: ["tests/**/*.{test,spec}.{ts,tsx}"],
      setupFiles: ["./tests/setup.ts"],
    },
  }),
);
