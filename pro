def procesar_horas_semanales(matriz_horas):
    """
    Calcula el total de horas semanales por recurso y clasifica su jornada laboral.
    Umbral estándar: hasta 40 horas semanales.
    """
    resultados = []

    for fila in matriz_horas:
        nombre = fila[0]
        # Sumamos las horas de Lunes a Viernes (índices del 1 al 5)
        horas_dias = fila[1:]
        total_horas = sum(horas_dias)

        # Lógica de negocio para clasificar la jornada
        if total_horas > 40:
            clasificacion = "Sobretiempo"
        else:
            clasificacion = "Horario estándar"

        resultados.append({
            "nombre": nombre,
            "total_horas": total_horas,
            "clasificacion": clasificacion
        })

    return resultados


def mostrar_reporte(resultados):
    """Imprime el reporte final de cada recurso."""
    print("Reporte de Jornada Laboral Semanal")
    print("-" * 55)
    for item in resultados:
        print(
            f"Recurso: {item['nombre']} | "
            f"Total horas: {item['total_horas']} | "
            f"Clasificación: {item['clasificacion']}"
        )


# Matriz de 4 recursos: [Nombre, Lunes, Martes, Miércoles, Jueves, Viernes]
matriz_equipo = [
    ["Ana Torres", 8, 8, 8, 8, 8],        # 40 horas -> Horario estándar
    ["Carlos Ruiz", 9, 8, 9, 8, 8],       # 42 horas -> Sobretiempo
    ["María Gómez", 7, 8, 7, 8, 6],       # 36 horas -> Horario estándar
    ["Luis Mendoza", 10, 9, 8, 8, 7],     # 42 horas -> Sobretiempo
]

# Ejecución
reporte = procesar_horas_semanales(matriz_equipo)
mostrar_reporte(reporte)
