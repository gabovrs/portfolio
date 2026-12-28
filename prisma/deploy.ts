import { execSync } from "node:child_process";

// Las previews de Vercel usan la misma base que producción: si migraran, un PR
// cambiaría el sitio publicado antes de fusionarse.
if (process.env.VERCEL_ENV === "preview") {
  console.log("Preview: se omiten las migraciones y la carga inicial.");
} else {
  execSync("prisma migrate deploy", { stdio: "inherit" });
  execSync("prisma db seed", { stdio: "inherit" });
}
