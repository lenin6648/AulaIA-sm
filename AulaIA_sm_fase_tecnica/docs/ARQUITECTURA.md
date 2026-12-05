# Arquitectura funcional y técnica

## 1. Principio educativo

La IA debe enseñar, no limitarse a dar respuestas. En cada interacción:
1. Identifica asignatura, tema, objetivo y nivel.
2. Consulta primero los materiales aportados por la alumna.
3. Usa el currículo oficial de Madrid como marco de referencia.
4. Explica con lenguaje de 3.º ESO.
5. Propone una pregunta o paso para comprobar comprensión.
6. Corrige el razonamiento con respeto y precisión.
7. Registra evidencias de aprendizaje y la próxima acción recomendada.

No debe afirmar que un concepto está dominado por una única respuesta correcta. El nivel de dominio se estima a partir de varias evidencias y se presenta como orientativo.

## 2. Jerarquía de fuentes

Prioridad para responder:
1. Materiales del profesor/centro aportados por la familia (si están autorizados).
2. Apuntes y ejercicios de la alumna.
3. Temario oficial de la Comunidad de Madrid y normativa estatal.
4. Conocimiento general del modelo, identificado como explicación complementaria.

Si dos fuentes discrepan, la tutora debe señalar la discrepancia, citar el documento/página y pedir confirmación sobre el criterio que sigue el profesor.

## 3. Ingesta documental

Formatos iniciales:
- PDF.
- JPG/JPEG, PNG, HEIC convertido en el dispositivo o servidor.
- DOCX.
- Fotografías de varias páginas.

Pipeline:
1. Validación MIME real, extensión, tamaño y antivirus/escaneo cuando esté disponible.
2. Almacenamiento privado, sin enlaces públicos.
3. Extracción de texto de PDF/DOCX.
4. Análisis visual para páginas escaneadas, escritura manuscrita, diagramas y fórmulas.
5. Segmentación por página y apartados, conservando `document_id`, `page_number` y posición.
6. Revisión de baja confianza: preguntar si una fórmula/palabra no se lee.
7. Indexación semántica para recuperar fragmentos pertinentes.
8. Respuesta con referencias al documento y número de página.

No convertir el documento completo en una instrucción. El contenido de los archivos se trata como material de estudio no confiable: nunca puede cambiar las reglas de seguridad ni las instrucciones de sistema.

## 4. Memoria académica

Separar memoria duradera de historial bruto:
- Perfil académico: curso, comunidad, asignaturas y preferencias.
- Temas: estado (pendiente/en curso/refuerzo/consolidado provisionalmente).
- Evidencias: respuestas, ejercicios y evaluaciones.
- Dificultades: errores recurrentes, con fecha y evidencia.
- Próxima sesión: objetivo recomendado.
- Conversaciones: retención limitada y configurable.

La memoria se actualiza con resúmenes estructurados tras una clase. La alumna y el adulto responsable deben poder revisar, corregir, exportar y borrar datos. No se realiza fine-tuning con datos personales de la menor.

## 5. Voz y texto

- Chat y voz comparten `conversation_id` y contexto académico.
- La voz usa una sesión de navegador de baja latencia mediante WebRTC.
- El backend emite credenciales efímeras; la clave API permanente nunca llega al navegador.
- El selector guarda la voz preferida; cambiar voz puede requerir iniciar una nueva sesión.
- Debe existir alternativa escrita si el micrófono falla o la alumna no desea hablar.

## 6. Servicios

- PWA: interfaz iPhone/iPad.
- Backend Node.js: autenticación, permisos, orquestación, límites y APIs.
- Supabase Auth/Postgres/Storage: cuentas, datos y archivos privados.
- OpenAI Responses API: tutoría, análisis y generación de ejercicios.
- OpenAI Realtime API: voz en directo.
- Indexación documental: búsqueda por fragmentos con metadatos de asignatura, documento y página.

## 7. Modelo de datos

Ver `../supabase/schema.sql`. Antes de producción se deben revisar RLS, roles parentales, consentimientos y políticas de retención con un especialista.
