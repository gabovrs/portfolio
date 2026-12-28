-- Agrega Buenprofe a una base que ya tiene datos. Corre una sola vez, así que
-- lo que edites o borres después en el panel se respeta.
-- En una base vacía no hace nada: ahí lo carga prisma/seed.ts.
INSERT INTO "Project" (
    "id", "slug", "title", "role", "period", "status", "statusLabel", "summary",
    "highlights", "tech", "metrics", "url", "linkLabel", "imageUrl", "imageAlt",
    "featured", "visible", "order", "updatedAt"
)
SELECT
    gen_random_uuid()::text,
    'buenprofe',
    'Buenprofe',
    'Desarrollo full-stack · individual',
    '2026',
    'LIVE',
    'En producción',
    'Plataforma de reseñas de profesores para estudiantes de la Universidad Diego Portales. Responde una pregunta concreta: ¿con quién tomo este ramo? Es la nueva versión de RankingFIC, rehecha desde cero.',
    ARRAY[
        'Ranking por ramo y facultad, ordenable por nota, claridad, dificultad y cuántos volverían a tomar el ramo con ese profe.',
        'Acceso solo con correo UDP y reseñas anónimas: el nombre de quien escribe nunca aparece.'
    ],
    ARRAY['Next.js', 'TypeScript', 'Prisma', 'PostgreSQL', 'Better Auth', 'Tailwind', 'Vitest'],
    '[]'::jsonb,
    'https://buenprofe.vercel.app',
    'buenprofe.vercel.app',
    '/seed/buenprofe.jpg',
    'Ranking de profesores de Ingeniería en Buenprofe',
    false,
    true,
    (SELECT COALESCE(MAX("order"), -1) + 1 FROM "Project"),
    CURRENT_TIMESTAMP
WHERE EXISTS (SELECT 1 FROM "Profile")
ON CONFLICT ("slug") DO NOTHING;
