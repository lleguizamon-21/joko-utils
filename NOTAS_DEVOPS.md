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

