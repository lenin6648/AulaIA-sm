# AulaIA.sm — Paquete de implementación técnica (Fase 1)

Este paquete es un **prototipo inicial navegable** y una base técnica para desarrollar AulaIA.sm.
No es todavía una aplicación conectada a OpenAI, Supabase ni un servicio de alojamiento.

## Configuración acordada

- Alumna: 3.º de ESO.
- Currículo de referencia: Comunidad de Madrid.
- Materiales: apuntes propios, libros/documentos escolares, temarios oficiales, ejercicios y exámenes anteriores.
- Uso: estudiar, comprender y preparar evaluaciones.
- Interacción: voz y texto indistintamente.
- Voz predeterminada inicial: `marin`; el diseño contempla un selector de voces.
- Personalidad: profesora equilibrada, cercana y exigente.
- Memoria: continuidad de progreso, dificultades, objetivos y clases.
- Archivos: PDF, documentos e imágenes/fotografías de apuntes.

## Contenido

- `pwa/`: demostración web adaptable a iPhone/iPad, con pantallas y controles de ejemplo.
- `backend/`: esqueleto de servidor Node.js; las llamadas reales a IA requieren configurar claves y validar los endpoints/modelos vigentes.
- `supabase/schema.sql`: esquema de datos inicial con aislamiento por usuario mediante RLS.
- `docs/ARQUITECTURA.md`: diseño técnico y flujo de aprendizaje.
- `docs/SEGURIDAD_Y_PRIVACIDAD.md`: decisiones necesarias antes de usarlo con una menor.
- `docs/CURRICULO_MADRID.md`: fuentes curriculares y cómo mantenerlas actualizadas.
- `docs/CONOCIMIENTO_Y_METODO_PEDAGOGICO.md`: conocimiento general, modos de enseñanza y política de fuentes.

## Cómo probar el prototipo

La carpeta `pwa` contiene una demo estática. Se puede abrir `index.html` en un navegador o desplegar esa carpeta en un hosting estático HTTPS. Algunas funciones de cámara/micrófono solo funcionan en contexto seguro (HTTPS) y requieren permiso del navegador.

En iPhone/iPad: una vez desplegada en una dirección HTTPS, abrir en Safari y usar **Compartir → Añadir a pantalla de inicio**.

## Qué NO hace todavía

- No autentica usuarios.
- No envía archivos a un servidor.
- No llama a OpenAI.
- No mantiene memoria entre dispositivos.
- No graba ni transmite audio.
- Los mensajes y análisis mostrados son demostrativos.

No introduzcas documentos reales de la menor en esta demo. Primero hay que desplegar backend, autenticación, almacenamiento privado y políticas de privacidad.

## Orden de construcción real

1. Crear proyecto Supabase y aplicar `supabase/schema.sql` tras revisión.
2. Configurar autenticación parental/alumna y almacenamiento privado.
3. Desplegar backend Node.js con secretos solo en el servidor.
4. Implementar tutoría escrita con Responses API.
5. Implementar análisis de documentos e imágenes con referencias a página.
6. Implementar sesiones de voz en navegador mediante WebRTC y credenciales efímeras.
7. Incorporar memoria académica estructurada, panel parental, límites y borrado.
8. Probar con material ficticio y después con material autorizado.

## Variables de entorno

Ver `backend/.env.example`. No compartas ni subas `.env` a repositorios.
