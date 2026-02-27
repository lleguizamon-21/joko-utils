# Ejercicio practico - DevOps-001

## Gestion de Java con SDKMAN! y pipeline local con Maven utilizando joko-utils

# Actividades del ejercicio
## 1.1.   Preparacion del entorno con SDKMAN!
## Que es SDKMAN! y para qué se utiliza en entornos Java/DevOps.
Software Development Kit Manager es una herramienta de linea de comandos diseñada para sistemas Unix (macOS, Linux, WSL en Windows) que permite instalar, gestionar y cambiar facilmente entre multiples versiones paralelas de kits de desarrollo de software (SDK). Es especialmente popular para gestionar JDKs de Java, Maven, Gradle, Kotlin y Scala, permitiendo cambiar de version sobre la marcha.

# Instalar SDKMAN! en su usuario de Linux.
- Para poder utilizar  SDKMAN en Linux  hay que tener instalado curl,  zip y unzip si el sistema  aun no tiene instaladas las dependencias ya mencionadas se instalan con  el siguiente comando

**$ sudo apt  install  zip unzip curl**

La instalacion de  SDKMAN se hace con el comando que contiene las instrucciones de instalación

**$ curl -s "https://get.sdkman.io" | bash**

al ejecutar el comando se crea un directorio con el nombre de .sdkman en donde se encuentran todas las herramientas necesarias para trabajar con SDKMAN

- A continuación se debe reinciar la terminar a ejecutar 
**$  source "$HOME/.sdkman/bin/sdkman-init.sh"**
  para que sdk este disponible para  ser utilizado.

- Verificamos la instalación con el comando 
**$ sdk version**  

# Listar las versiones disponibles de Java a través de SDKMAN! y seleccionar una versión LTS apropiada (por ejemplo, una versión 11 o 17).

- Para listar las  versiones disponibles de Java con SDKMAN 

**$ sdk list java**

- Selecionar una version adecuada de la lista e  instalarla

**$ skd  install  java 11.0.12- open**  

# Configurar dicha versión como predeterminada en su entorno.

Al terminar la  instalación de  java  te pregunta si deseas establecer  dicha  version como predenterminada,  afirmas  y  ya queda  configurado  de esa manera

# Verificar que el sistema utiliza la versión de Java configurada con SDKMAN!.

Al ejecutar  el comando 

**$  java --version**

Nos aparece la  versión de Java  que está utilizando nuestro sistema 

# 1.2 Instalación de Maven desde el repositorio oficial de Ubuntu
- Utilizar el gestor de paquetes de Ubuntu para instalar Maven.

**$  sudo apt install  maven**

- Verificar la versión instalada de Maven.

**$  mvn --version**

-  Para  solicitar que se configure la versión utilizada se utiliza el siguiente comando 

**$ sudo update-alternatives --config mvn**

## Comprobar qué versión de Java está utilizando Maven y confirmar que coincide con la versión gestionada por SDKMAN!.
El comando que permite ver la versión de maven  instalada también muestra más detalles como la versión de java  utilizada

**$ mvn --v**

resultado = Apache Maven 3.9.12 (848fbb4bf2d427b72bdb2471c22fced7ebd9a7a1)
Maven home: /home/lleguizamon/.sdkman/candidates/maven/current
Java version: 11.0.12, vendor: Oracle Corporation, runtime: /home/lleguizamon/.sdkman/candidates/java/11.0.12-open
Default locale: es_ES, platform encoding: UTF-8
OS name: "linux", version: "6.17.0-14-generic", arch: "amd64", family: "unix"
 
# 1.3. Obtención y exploración del proyecto joko-utils
- Clonar el repositorio remoto joko-utils en su entorno local.

Para  clonar el respositorio se accede a él y se copia su  respectivo  enlace para poder a continuación ejecutar  el  siguiente comando 

**$ git  clone https://github.com/jokoframework/joko-utils.git**

- Crear o actualizar el archivo NOTAS_DEVOPS.md en la raíz del proyecto.

Para crear  un  nuevo archivo NOTAS_DEVOPS.md en la raiz del proyecto joko-utils primero se accede a él con el comando 

**$  cd joko-utils**

luego se ejecuta

**$ touch NOTAS_DEVOPS.md**

para crear el archivo 

## Identificar y registrar en dicho archivo:
- Ubicación del archivo pom.xml.
- Estructura de directorios principales (src/main/java, src/test/java, etc.).
tr
- Cualquier referencia dentro del proyecto que apunte a procesos de integración continua (por ejemplo, directorios de workflows o configuraciones de CI, si las hubiera).

# Ubicación de  pom.xml
**$ realpath  pom.xml**
develve la ubicación del archivo pom.xml en el sistema
/home/lleguizamon/joko-utils/pom.xml

# Estructura  de directorios  principales
Para ver la estructura de un directorio se debe acceder al mismo con
**$ cd src**  por ej
Y ejecutar el comando
**$ tree**
resultado
.
├── main
│   └── java
│       └── io
│           └── github
│               └── jokoframework
│                   ├── utils
│                   │   ├── constants
│                   │   │   └── JokoConstants.java
│                   │   ├── csv
│                   │   │   └── CsvUtils.java
│                   │   ├── date
│                   │   │   ├── DateTimeUtils.java
│                   │   │   └── TimeUtils.java
.
.
.

# Una referencia que apunta a integración  continua es el uso de GitHub,  tambitambién la existencia de  archivos de test

#  1.4. Simulación de pipeline CI local con Maven
El objetivo es que el aprendiz ejecute localmente las fases estándar de un ciclo de build con Maven sobre joko-utils, en el orden correcto, sin que se le indiquen los comandos.
##  Investigar las fases y objetivos básicos de Maven necesarios para:
Los comandos indicados a  continuación son los necesarios para  seguir  las fases  de Maven

- Limpiar el proyecto.

**$  mvn clean**

- Validar la configuración.

**$ mvn validate**

- Compilar el código.

**$ mvn compile**

- Ejecutar los tests.

**$  mvn test**

- Generar el artefacto empaquetado.

**$  mvn package**

## Verificar la generación del artefacto (por ejemplo, un archivo .jar en el directorio correspondiente) e indicar en NOTAS_DEVOPS.md:
Para  la verifciacón se utiliza el siguiente comando

**$ mvn verify**

devuelve  
[INFO] -------------------------------------------------------
[INFO]  T E S T S
[INFO] -------------------------------------------------------
[INFO] Running io.github.jokoframework.template.TemplateUtilTest
[INFO] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.163 s -- in io.github.jokoframework.template.TemplateUtilTest
[INFO] Running io.github.jokoframework.uuid.UUIDGenerationTest
[main] INFO io.github.jokoframework.uuid.UUIDGenerationTest - Running collision detection test for 30sec. 

### ruta de uno de los archivos .jar generado 
/home/lleguizamon/joko-utils/surefirebooter-20260217112651660_3.jar


# 1.5. Creación de un script de pipeline local
El aprendiz debe crear un script de shell (por ejemplo, run-ci.sh) que:
- Consulte y muestre en pantalla la versión de Java activa y la versión de Maven instalada.
- Ejecuta de manera secuencial las fases de Maven definidas en el punto anterior (limpiar, validar, compilar, probar, empaquetar).
- Muestre mensajes claros al inicio y al final del “pipeline local”.

Resultados del  script  
lleguizamon@lleguizamon-System-Product-Name:~/joko-utils$ ./run-ci.sh 
----------------------------------------------------------
INICIANDO PIPELINE LOCAL - joko-utils
----------------------------------------------------------
Verificando entorno...
openjdk version "11.0.12" 2021-07-20
Apache Maven 3.9.12 (848fbb4bf2d427b72bdb2471c22fced7ebd9a7a1)

Ejecutando fases de Maven: clean validate compile test package...
[INFO] Scanning for projects...
[INFO] 
[INFO] -----------------< io.github.jokoframework:joko-utils >-----------------
[INFO] Building joko-utils 0.6.9
[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[INFO] 
[INFO] --- clean:3.2.0:clean (default-clean) @ joko-utils ---
[INFO] Deleting /home/lleguizamon/joko-utils/target
[INFO] 
[INFO] --- enforcer:3.0.0-M3:enforce (enforce-maven-3) @ joko-utils ---
.
.
.

# 1.6. Cambio mínimo en el código y re-ejecución del pipeline
El aprendiz debe:
- Seleccionar una clase sencilla dentro del código fuente de joko-utils (por ejemplo, alguna utilidad de fechas, UUID u otra funcionalidad simple).
-  Realizar un cambio mínimo controlado, por ejemplo:
      -  Ajustar un mensaje de log. 
      -  Agregar un método simple no disruptivo.
-  Volver a ejecutar el script de pipeline local.

El archivo modificado es DateTimeUtils.java, se agrego un mensaje  de log simple en  public static Date getDateUntilEndOfMonth() 

y devolvió errores a la hora de la ejecución del script [INFO] ------------------------------------------------------------------------
[INFO] Total time:  2.971 s
[INFO] Finished at: 2026-02-17T15:28:34-03:00
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.apache.maven.plugins:maven-compiler-plugin:3.13.0:compile (default-compile) on project joko-utils: Compilation failure: Compilation failure: 
[ERROR] /home/lleguizamon/joko-utils/src/main/java/io/github/jokoframework/utils/date/DateTimeUtils.java:[405,18] illegal character: '\u00a8'
[ERROR] /home/lleguizamon/joko-utils/src/main/java/io/github/jokoframework/utils/date/DateTimeUtils.java:[405,27] ';' expected
[ERROR] /home/lleguizamon/joko-utils/src/main/java/io/github/jokoframework/utils/date/DateTimeUtils.java:[405,37] ';' expected
[ERROR] /home/lleguizamon/joko-utils/src/main/java/io/github/jokoframework/utils/date/DateTimeUtils.java:[405,44] illegal character: '\u00a8'
[ERROR] /home/lleguizamon/joko-utils/src/main/java/io/github/jokoframework/utils/date/DateTimeUtils.java:[405,47] not a statement
[ERROR] /home/lleguizamon/joko-utils/src/main/java/io/github/jokoframework/utils/date/DateTimeUtils.java:[405,57] ';' expected
[ERROR] -> [Help 1]
[ERROR] 
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.

# 1.7. Reflexión DevOps
## ¿Por qué es útil gestionar múltiples versiones de Java con una herramienta como SDKMAN! en un contexto DevOps?

Es útil porque nos permite gestionar nuevas versiones con facilidad, mantener el  sistema  limpio al gestionar todo  desde un solo lugar y nos permite asignar una version especifica  de java a un proyecto, es idel para trabajar en varios proyectos 

## ¿Qué ventajas y desventajas ves en utilizar Maven desde el repositorio de Ubuntu frente a otras formas de instalación?

La ventaja  principal es  la gestión automática de dependencias y una  de la desventaja mas  grande  es el menor rendimiento

## ¿Qué pasos de este ejercicio se asemejan a un pipeline de CI real en Jenkins o GitHub Actions?

Se parece en la creación del script ya que ambos son instrucciones que pueden ser automátizadas para ejecutar tareas

##  ¿En qué etapa del proceso se detectarían fallos de compilación o tests que impedirían desplegar a un entorno productivo?

El la fase de compilación


--------------------------------------------------------------------------------------------------------
#  Ejercicio práctico - DevOps-002
## Introducción a la Infraestructura de CI: Docker y Jenkins

## 2. Actividades del ejercicio
### 2.1. Instalación y configuración de Docker Engine
El alumno debe:
- Investigar y ejecutar los comandos para instalar Docker Engine (Community Edition) desde el repositorio oficial de Docker para Ubuntu.

- Para instalar docker primeramente instalamos algunos paquetes previos necesarios con el siguiente comando

**$ sudo apt install ca-certificates curl**

- Luego agregamos la clave GPG 
 
**$ sudo install -m 0755 -d /etc/apt/keyrings**
**$ sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc**
**$ sudo chmod a+r /etc/apt/keyrings/docker.asc**

- Agregamos el repositorio Docker a las fuentes de Apt

**$  sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF**

-  Actualizamos de nuevo la lista  de paquetes para que se reconozca la adición

**$ sudo apt upadate**

- Para instalar la versión más reciente de Docker ejecutamos el siguiente comando 

**$ sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin**

- Confirmamos si Docker se está ejecutando con:

**$ sudo systemctl status docker**

- Configurar su usuario de Linux para que pueda ejecutar comandos de Docker sin necesidad de usar sudo (gestión del grupo docker).

- Para ejecutar Docker sin privilegios de sudo se debe seguir  los siguientes pasos 
- Crear el grupo docker 

**$ sudo groupadd docker**

- Añadir nuestro usuario

**$ sudo usermod -aG docker $USER**

Luego cerramos sesión y volvemos a iniciar para que se guarden los cambios

- Verificar la instalación ejecutando el contenedor de prueba hello-world.
Podemos  ejecutar el contenedor  de prueba  con:

**$ docker run hello-world**

resultado:

lleguizamon@lleguizamon-System-Product-Name:~$ docker run hello-world

Hello from Docker!
This message shows that your installation appears to be working correctly.

- Al ejecutar 

**$ Docker  --version**

lleguizamon@lleguizamon-System-Product-Name:~$ docker --version
Docker version 29.2.1, build a5c7197

## 2.2. Despliegue de Jenkins en Docker
### El objetivo es tener un servidor de automatización funcional aislado del sistema operativo principal.
El alumno debe:
- Investigar en Docker Hub cuál es la imagen oficial LTS (Long Term Support) de Jenkins (jenkins/jenkins).
- Diseñar el comando docker run necesario para:
- Exponer la interfaz web de Jenkins (puerto 8080).
- Crear y montar un volumen de datos para asegurar la persistencia (esto es crítico: los datos deben sobrevivir a la destrucción del contenedor).
- Iniciar el contenedor y acceder a los logs para obtener la contraseña inicial de administrador.

- Comando Docker run:

**$ docker run -d -p 8080:8080 -v jenkins_home:/var/jenkins_home --name mi-jenkins jenkins/jenkis:lts**

-d/detached: Corre el cotenedor en segundo plano para seguir usando la terminal
-p: Mapea el puerto 8080 de mi máquina al puerto 8080 del contenedor
-v: Crea el volumen de datos con el nombre que se le fue asignado en el comando
--name: Le asigna un nombre amigable al contenedor para gestionarlo fácilmente

**$  docker ps**

lleguizamon@lleguizamon-System-Product-Name:~$ docker ps
CONTAINER ID   IMAGE                 COMMAND                  CREATED         STATUS         PORTS                                                    NAMES
a6278653ce25   jenkins/jenkins:lts   "/usr/bin/tini -- /u…"   9 minutes ago   Up 9 minutes   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp, 50000/tcp   mi-jenkin

## 2.3. Configuración inicial de Jenkins
El alumno debe acceder a http://localhost:8080 y completar:
- Desbloqueo con la contraseña inicial.
- Instalación de plugins sugeridos.
- Creación del usuario administrador.

## 2.4. Configuración de Herramientas (Global Tool Configuration)
###  Desafío conceptual: El contenedor de Jenkins NO tiene acceso al SDKMAN! ni al Maven instalados en su Ubuntu en el ejercicio anterior. Es un sistema aislado.
El alumno debe:
- Ir a "Administrar Jenkins" > "Tools".
- Configurar la instalación automática de JDK (preferiblemente JDK 11 o 17, coincidiendo con el proyecto). Nota: Puede requerir una cuenta de Oracle o usar instaladores de Adoptium disponibles en los plugins.
- Configurar la instalación automática de Maven (versión reciente).

### Por qué Jenkins no puede ver el Java instalado en su máquina host y por qué es necesario configurarlo de nuevo dentro de la herramienta?
Porque cuando  Jenkins corre en un contenedor este maneja el concepto de caja de cristal y crea un entorno totalmente aislado del sistema operativo principal, por eso es necesario configurar todo de nuevo porque necesita sus propias librerias/herramientas, etc.

## 2.5. Creación del Job "joko-utils-build"
El alumno debe crear una "Tarea de estilo libre" (Freestyle Project) o un "Pipeline" simple que:
- Gestione Código Fuente: Se conecte a su repositorio (fork) de Github creado en DevOps-001.
- Build Environment: Utilice las herramientas Maven y Java configuradas en el punto 2.4.
- Build Steps: Ejecute los objetivos de Maven: clean package.
  - Nota: No se debe usar el script run-ci.sh todavía, sino invocar Maven directamente desde la configuración de Jenkins.


## 2.6. Ejecución y Verificación
- Ejecutar la tarea ("Construir ahora").
- Analizar la "Salida de consola" (Console Output).
- Verificar que el build termina en SUCCESS.
- Localizar en el workspace de Jenkins (a través de la interfaz web) el archivo .jar generado.
El archivo .jar fue localizado en la interfaz web, adjunto captura en la carpeta de evidencias

## 2.7. Reflexión DevOps II
### ¿Cuál es la ventaja de correr Jenkins en Docker en lugar de instalarlo nativamente en el servidor?
La ventaja principal es la portabilidad con la que cuenta, se puede mover el  proyecto a cualquier máquina que tenga Docker,  también aislar las dependencias ayuda a evitar conflictos

### ¿Qué es un Volumen en Docker y qué pasaría con tu configuración de Jenkins si no lo hubieras usado al apagar el contenedor?
El volumen es una carpeta que vive fuera del contenedor, un espacio en el disco duro del host que se usa para guardar  todas sus cosas importantes, el volumen permite que jenkins tenga memoria si no se usa el contenedor sería practicamente un usar y tirar

### En el ejercicio 1 ejecutaste los tests manualmente o por script. ¿Qué valor aporta Jenkins al ejecutar estos tests automáticamente cada vez que se hace un cambio?
Ejecute los cambios de manera manueal, Jenkins al ejecutar los tests de manera automatica permite detectar errores en cuestión de segundos y adyuda a reducir el  error humano al ser un proceso automatizado

--------------------------------------------------------------------------------------------------------

# 3. Actividades del ejercicio
## Configuración de Ansible con Jenkins Master
Se instaló Ansible mediante el gestor de paquetes de Python, asegurando la disponibilidad de los ejecutables ansible y ansible-playbook, teniendo en cuenta sus componentes clave que son el inventario y el playbook de  automatización

## Configuración de autenticación SSH por claves.
La comunicación entre el Jenkins Master y el Target se aseguró mediante el uso de llaves SSH, utilizando el algoritmo ED25519 por su alta eficiencia y seguridad. Se generó un par de claves en el entorno de Jenkins y se distribuyó la llave pública al archivo authorized_keys del usuario laila en el contenedor destino, garantizando así un acceso seguro y sin contraseñas. Esta configuración se complementó con la aplicación de permisos estrictos en los directorios .ssh (700) y la desactivación de la comprobación estricta de host en el inventario de Ansible, permitiendo una orquestación automatizada fluida y robusta.

## Contenido completo del inventario Ansible.
```
all:
  children:
    servidores_target:
      hosts:
        target1:
          ansible_host: "d57bfd081d67"
          ansible_user: "laila"
          ansible_ssh_private_key_file: "/var/jenkins_home/.ssh/id_ed25519"
          ansible_ssh_common_args: "-o StrictHostKeyChecking=no"

```
## Contenido completo del playbook de despliegue.
```
---
- name: Despliegue de aplicación Java con Jenkins y Ansible
  hosts: servidores_target
  become: true
  vars:
    java_version: "openjdk-11-jre-headless"
    dest_path: "/opt/joko-app"
    jar_name: "joko-utils.jar"               # Nombre de tu artefacto generado
    user_name: "laila"                       # Usuario que ejecutará la app

  tasks:
    # ---------------------------------------------------------
    # 4.3.1. TAREAS OBLIGATORIAS
    # ---------------------------------------------------------

    - name: Asegurar la instalación de Java (JRE)
      apt:
        name: "{{ java_version }}"
        state: present
        update_cache: yes

    - name: Crear el directorio de destino para la aplicación
      file:
        path: "{{ dest_path }}"
        state: directory
        owner: "{{ user_name }}"
        group: "{{ user_name }}"
        mode: '0755'

    - name: Copiar el artefacto .jar desde el workspace al servidor destino
      copy:
        src: "target/joko-utils-0.6.9.jar"
        dest: "{{ dest_path }}/{{ jar_name }}"
        owner: "{{ user_name }}"
        group: "{{ user_name }}"
        mode: '0644'

    # ---------------------------------------------------------
    # 4.3.2. TAREAS OPCIONALES (EXTENSIÓN)
    # ---------------------------------------------------------

    - name: Limpiar procesos anteriores de la aplicación
      shell: "ps aux | grep {{ jar_name }} | grep -v grep | awk '{print $2}' | xarg>
      become: true
      ignore_errors: yes

    - name: Ejecutar la aplicación en segundo plano
      shell: "nohup /usr/bin/java -jar {{ dest_path }}/{{ jar_name }} > {{ dest_path }}/app.log 2.log 2>&1 &"
      async: 60           # Tiempo máximo que Ansible esperará
      poll: 0             # No esperar a que termine (fuego y olvido)
      become: true

    - name: Pausa breve para permitir el inicio
      pause:
        seconds: 5

    - name: Verificar si el proceso Java está activo
      shell: "pgrep -f {{ jar_name }}"
      register: app_check
      changed_when: false
      failed_when: false

    - name: Mostrar estado final
      debug:
        msg: "La aplicación está corriendo perfectamente en el Target."
      when: app_check.rc == 0

```

## Plantilla del servicio systemd (si aplica).
```
[Unit]
Description=Joko Utils Application
After=network.target

[Service]
User=laila
WorkingDirectory=/opt/joko-app
ExecStart=/usr/bin/java -jar /opt/joko-app/joko-utils.jar
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target

```
## Explicación de cómo se integró Ansible dentro del Job de Jenkins.

Primero se instaló el plugin de ansible en jenkins, luego se configuraron las instalaciones de ansible, agregando el nombre y el directorio en el que  jenkins lo va a buscar, y para finalizar se configuro en el job de jenkins el build Step agregando las respectivas rutas del inventario y el archivo de despliegue

## Breve reflexión sobre:
- Ventajas del uso de Ansible para CD.
Una de las principales ventajas es su arquitectura sin agentes, ya que ansible se conecta por medio de ssh se simplifica mucho la gestión de la infraestructura, también la idempotencia ya que aunque el playbook se ejecute varias veces ansible solo aplica los cambios si es necesario,  además se integra perfectamente con Jenkins  y tiene una sintaxis sencilla al utilizar YAML

- Importancia de la idempotencia y la automatización.
La idempotencia y la  automatización son muy importantes  para  poder convertir un sistema frágil en sistemas resistentes  y predecibles, al automatizar  eliminamos la carga operativa y el error humano y la idempotencia asegura que las ejecuciones sean seguras

### Al finalizar el desafio se consigue el flujo técnico de integración

Usuario ejecuta Job en  Jenkins
|
Jenkins invoca ansible-playbook
|
Ansible lee inventory
|
Conexión SSH al servidor remoto
|
Se ejecutan las  tareas  indicadas
|
Y el resultado se muestra  en la consola de Jenkins

