# Activar cuentas reales con Supabase

La interfaz ya está preparada para Supabase Auth y la base de datos. Para que el registro, el inicio de sesión, las aprobaciones y el progreso en la nube funcionen, completa esta configuración.

## 1. Crear el proyecto
1. Entra en https://supabase.com y crea una cuenta/proyecto.
2. Guarda la contraseña de la base de datos en un gestor seguro.
3. En el panel del proyecto abre **SQL Editor**.
4. Copia y ejecuta todo el contenido de `supabase/schema.sql`.

Esto crea perfiles, progreso, historial de calificaciones, reglas Row Level Security y la función segura de aprobación. Cada registro nuevo se crea automáticamente como alumno pendiente. Las notas quedan protegidas: cada alumno ve las suyas y el administrador puede consultar todas.

## 2. Configurar las claves públicas
1. En Supabase abre **Project Settings → API** (o **Connect**).
2. Copia la Project URL y la clave pública **anon / publishable**.
3. Edita `supabase-config.js` en este repositorio:
   - `url`: Project URL.
   - `anonKey`: clave pública anon/publishable.
4. Guarda el cambio. Es normal que la clave pública esté en el frontend; las políticas RLS protegen los datos.

**Nunca** uses la clave `service_role`, una secret key ni la contraseña de la base de datos en archivos del navegador o en GitHub.

## 3. Crear tu administrador principal
1. Abre la academia y usa **Acceder → Crear cuenta** con el correo que será el administrador.
2. Confirma el correo desde el mensaje de Supabase (si la confirmación está activada).
3. En Supabase → SQL Editor ejecuta el bloque de actualización al final de `supabase/schema.sql`, sustituyendo `YOUR_ADMIN_EMAIL` por ese mismo correo.
4. Cierra sesión y vuelve a entrar. Aparecerá el botón **Administrar**.

Ese cambio inicial se hace manualmente desde el panel seguro de Supabase. No existe registro público de administradores: los nuevos registros siempre reciben el rol `student` y estado `pending`.

## 4. Aprobar alumnos
Los estudiantes crean su cuenta y confirman su correo. Hasta que el administrador los apruebe, no podrán iniciar una sesión de aprendizaje. El administrador verá las solicitudes pendientes en **Administrar** y podrá aprobarlas.

## 5. Verificación antes de invitar alumnos
- Prueba un registro con un correo secundario.
- Confirma que no puede acceder mientras está pendiente.
- Apruébalo desde la cuenta administradora.
- Inicia sesión como alumno y completa una unidad.
- Comprueba en Supabase → Table Editor → `student_progress` que se guardó el progreso.
- Completa una evaluación y comprueba que el intento se guarda en `assessment_results`.
- Entra como administrador y abre **Administrar → Calificaciones e historial** para consultar los intentos de todos los alumnos.
- Si una evaluación obtiene 70% o menos, confirma que aparece el plan de refuerzo y que, al completar sus ejercicios, se desbloquea la evaluación especial.

## Qué falta para producción
La conexión de este proyecto ya está configurada. Antes de abrir el registro al público, confirma el dominio final en **Authentication → URL Configuration** y revisa las opciones de correo/SMTP.
