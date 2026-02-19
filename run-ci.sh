#!/bin/bash

# Función para imprimir separadores
print_separator() {
    echo "----------------------------------------------------------"
}

print_separator
echo "INICIANDO PIPELINE LOCAL - joko-utils"
print_separator

# 1. Consultar y mostrar versiones de Java y Maven
echo "Verificando entorno..."
java -version 2>&1 | head -n 1
mvn -version | head -n 1
echo ""

# 2. Ejecución secuencial de fases de Maven
# (limpiar, validar, compilar, probar, empaquetar)
echo "Ejecutando fases de Maven: clean validate compile test package..."

# Usamos 'mvn clean package' ya que 'package' incluye 
# automáticamente validate, compile y test por el ciclo de vida de Maven.
mvn clean package

# Verificar si el comando anterior fue exitoso
if [ $? -eq 0 ]; then
    print_separator
    echo "PIPELINE FINALIZADO CON ÉXITO"
    echo "El artefacto (.jar) se encuentra en la carpeta /target"
    print_separator
else
    print_separator
    echo "EL PIPELINE FALLÓ DURANTE LA EJECUCIÓN"
    print_separator
    exit 1
fi
