
# Lunara - Infraestructura como Código

Proyecto de infraestructura como código (IaC) para Lunara, gestionado con Terraform sobre Google Cloud.

## Alcance

- Separación de ambientes de desarrollo (dev) y producción (prod).
- Módulo reutilizable para la creación de cuentas de servicio.
- Configuración de permisos IAM.
- Habilitación de API requeridas por la arquitectura Serverless y Event-Driven.
- Administración de Firestore y Cloud Storage en el ambiente de desarrollo.
- Preparación para automatizar validaciones y despliegues mediante CI/CD.

## Estructura del proyecto

- `environments/dev`: configuración de infraestructura de desarrollo.
- `environments/prod`: plantilla de referencia para producción.
- `modules/iam`: módulo reutilizable para la gestión de identidades.

## Requisitos

- Terraform CLI.
- Google Cloud CLI.
- Credenciales de Application Default Credentials.
- Permisos sobre el proyecto de Google Cloud correspondiente.

## Validación

Desde `environments/dev`:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Revisar el resultado de `plan` antes de autorizar cualquier aplicación de cambios.

## Estado de Terraform

El entorno de desarrollo utiliza actualmente estado local. Se contempla configurar un backend remoto en Cloud Storage con acceso restringido y versionado.

## Seguridad

- No publicar archivos de estado de Terraform.
- No almacenar claves, credenciales ni secretos en Git.
- Mantener permisos IAM bajo el principio de mínimo privilegio.
- Revisar y aprobar los planes antes de ejecutar `terraform apply`.

## Producción

La carpeta `environments/prod` es una plantilla de referencia. No debe ejecutarse `terraform apply` en producción hasta definir la importación de recursos existentes, el backend remoto y los controles de protección correspondientes.
