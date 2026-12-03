# Práctica DevOps End-to-End: Azure, Terraform, Docker, Kubernetes y Azure DevOps

Este repositorio contiene una práctica integral que simula el ciclo de vida completo de despliegue de una aplicación web, combinando **Infraestructura como Código (IaC)**, **contenedorización**, **orquestación** y **integración/entrega continua (CI/CD)**.

---

## 🏗️ Arquitectura y Estructura del Proyecto

```text
practica-devops-plus/
├── app/
│   └── index.html          # Código fuente de la aplicación web estática
├── Dockerfile              # Definición de imagen optimizada con Nginx Alpine
├── .dockerignore           # Exclusión de archivos innecesarios en el build
├── k8s/
│   ├── deployment.yaml     # Despliegue y réplicas de pods en Kubernetes
│   └── service.yaml        # Exposición de red interna/externa del servicio
├── terraform/
│   ├── main.tf             # Aprovisionamiento de infraestructura (Azure / Docker)
│   ├── variables.tf        # Parametrización de recursos
│   └── outputs.tf          # Salidas clave (IPs, nombres de recursos)
├── azure-pipelines.yml     # Pipeline automatizado de CI/CD en Azure DevOps
└── README.md               # Documentación del proyecto
```

---

## 🛠️ Stack Tecnológico

* **Infraestructura como Código:** Terraform
* **Contenedores:** Docker
* **Orquestación:** Kubernetes (Local con Docker Desktop / Azure Kubernetes Service - AKS)
* **CI/CD:** Azure DevOps Pipelines
* **Nube objetivo:** Microsoft Azure (Resource Groups, ACR, AKS)

---

## 🚀 Guía de Ejecución Rápida

### 1. Infraestructura con Terraform
Inicializa y aprovisiona los recursos definidos en `terraform/`:

```bash
cd terraform
terraform init
terraform plan
terraform apply -auto-approve
```

### 2. Construcción de Imagen con Docker
Empaqueta la aplicación web ubicada en `app/`:

```bash
docker build -t mi-web:v1 .
```

### 3. Despliegue en Kubernetes
Aplica los manifiestos de despliegue y servicio sobre el clúster activo:

```bash
kubectl apply -f k8s/
kubectl get pods
kubectl get services
```

Para probar localmente mediante redirección de puertos:
```bash
kubectl port-forward service/web-service 8080:80
# Abrir en el navegador: http://localhost:8080
```

### 4. Automatización CI/CD (Azure DevOps)
El archivo `azure-pipelines.yml` está configurado para ejecutarse automáticamente ante cambios en la rama `main`:
1. **Stage Build (CI):** Construye la imagen Docker y la etiqueta con el `BuildId`.
2. **Stage Deploy (CD):** Despliega los manifiestos actualizados hacia el clúster de Kubernetes.

---

# Práctica DevOps End-to-End: Azure, Terraform, Docker, Kubernetes y Azure DevOps

Este repositorio contiene una práctica integral que simula el ciclo de vida completo de despliegue de una aplicación web, combinando **Infraestructura como Código (IaC)**, **contenedorización**, **orquestación** y **integración/entrega continua (CI/CD)**.

---

## 🏗️ Arquitectura y Estructura del Proyecto

```text
practica-devops-plus/
├── app/
│   └── index.html          # Código fuente de la aplicación web estática
├── Dockerfile              # Definición de imagen optimizada con Nginx Alpine
├── .dockerignore           # Exclusión de archivos innecesarios en el build
├── k8s/
│   ├── deployment.yaml     # Despliegue y réplicas de pods en Kubernetes
│   └── service.yaml        # Exposición de red interna/externa del servicio
├── terraform/
│   ├── main.tf             # Aprovisionamiento de infraestructura (Azure / Docker)
│   ├── variables.tf        # Parametrización de recursos
│   └── outputs.tf          # Salidas clave (IPs, nombres de recursos)
├── azure-pipelines.yml     # Pipeline automatizado de CI/CD en Azure DevOps
└── README.md               # Documentación del proyecto
```

---

## 🛠️ Stack Tecnológico

* **Infraestructura como Código:** Terraform
* **Contenedores:** Docker
* **Orquestación:** Kubernetes (Local con Docker Desktop / Azure Kubernetes Service - AKS)
* **CI/CD:** Azure DevOps Pipelines
* **Nube objetivo:** Microsoft Azure (Resource Groups, ACR, AKS)

---

## 🚀 Guía de Ejecución Rápida

### 1. Infraestructura con Terraform
Inicializa y aprovisiona los recursos definidos en `terraform/`:

```bash
cd terraform
terraform init
terraform plan
terraform apply -auto-approve
```

### 2. Construcción de Imagen con Docker
Empaqueta la aplicación web ubicada en `app/`:

```bash
docker build -t mi-web:v1 .
```

### 3. Despliegue en Kubernetes
Aplica los manifiestos de despliegue y servicio sobre el clúster activo:

```bash
kubectl apply -f k8s/
kubectl get pods
kubectl get services
```

Para probar localmente mediante redirección de puertos:
```bash
kubectl port-forward service/web-service 8080:80
# Abrir en el navegador: http://localhost:8080
```

### 4. Automatización CI/CD (Azure DevOps)
El archivo `azure-pipelines.yml` está configurado para ejecutarse automáticamente ante cambios en la rama `main`:
1. **Stage Build (CI):** Construye la imagen Docker y la etiqueta con el `BuildId`.
2. **Stage Deploy (CD):** Despliega los manifiestos actualizados hacia el clúster de Kubernetes.

---

## 🔒 Buenas Prácticas Aplicadas
* **Inmutabilidad y optimización:** Uso de imágenes base ligeras (`nginx:alpine`) y archivo `.dockerignore`.
* **Separación de responsabilidades:** Código de aplicación, manifiestos de orquestación e infraestructura desacoplados en carpetas independientes.
* **Seguridad:** Sin credenciales hardcodeadas; preparado para gestión de secretos mediante variables de entorno o Azure Key Vault.
## 🔒 Buenas Prácticas Aplicadas
* **Inmutabilidad y optimización:** Uso de imágenes base ligeras (`nginx:alpine`) y archivo `.dockerignore`.
* **Separación de responsabilidades:** Código de aplicación, manifiestos de orquestación e infraestructura desacoplados en carpetas independientes.
* **Seguridad:** Sin credenciales hardcodeadas; preparado para gestión de secretos mediante variables de entorno o Azure Key Vault.
