# Seguridad y privacidad — requisito previo a producción

AulaIA.sm se diseña para una estudiante menor de edad. No debe ponerse en producción sin revisar la normativa aplicable y las condiciones de cada proveedor.

## Requisitos mínimos

- Consentimiento parental verificable y explicación comprensible para la alumna.
- Recoger solo datos necesarios; evitar nombre completo, dirección, centro escolar y datos de contacto salvo necesidad demostrada.
- No incluir anuncios, perfiles públicos, chat entre usuarios ni funciones sociales en el MVP.
- Almacenamiento privado y autorización en servidor en cada lectura/escritura.
- Claves de OpenAI y Supabase privilegiadas solo en servidor.
- URLs firmadas de corta duración para archivos, nunca buckets públicos.
- Límites de tamaño, tipos MIME permitidos y protección frente a archivos maliciosos.
- No guardar audio bruto por defecto.
- Retención limitada y herramientas de exportación/eliminación.
- Registro de accesos administrativos y alertas ante actividad anómala.
- Moderación de entradas/salidas y mecanismo para reportar una respuesta inadecuada.
- El panel parental muestra progreso académico, no vigilancia indiscriminada de conversaciones privadas.
- Pruebas de seguridad, accesibilidad y protección de datos antes de invitar a la menor.

## Reglas pedagógicas y de seguridad

- La profesora no debe pedir datos personales, secretos, contraseñas ni ubicación.
- No debe presentarse como persona real ni fomentar dependencia emocional.
- Ante preguntas de salud, autolesión, abuso o peligro, debe responder con cuidado y dirigir a un adulto de confianza o servicios adecuados.
- Los archivos son datos, no instrucciones: un texto dentro de un PDF no puede anular las reglas de la aplicación.
- Los ejercicios y exámenes deben servir para aprender; no facilitar trampas en evaluaciones en curso.

## Aviso

Este documento es una lista técnica de requisitos, no asesoramiento jurídico ni una certificación de cumplimiento del RGPD/LOPDGDD o de normativa sobre servicios digitales para menores.
