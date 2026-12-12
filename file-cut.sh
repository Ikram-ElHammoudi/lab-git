#!/bin/bash

archivo=$1

total=$(wc -l < "$archivo")
#Con el comando de wc lo que hacemos es contar las lineas que tiene el archivo
lineas=$((total/4))
#Ahora dividimos las lineas del archivo entre el numero de nuestro usuario, queriendo conservar el cuatro superior

head -n "$lineas" "$archivo" > "${archivo%.fastq}_cut.fastq"
#con el comando head lo que hacemos es guardar las lineas seleccionadas en un archivo terminado en _cut.fastq

