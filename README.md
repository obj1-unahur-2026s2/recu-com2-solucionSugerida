# Universidad nacional de Hurlingham
## Programación con Objetos I
## Examen recuperatorio de parcial

## Criterio de evaluación

Se evaluará su solución prestando especial atención a:

- Entendimiento y correcta aplicación de los conceptos vistos en la cursada: Objeto y mensaje, referencias y encapsulamiento, polimorfismo, colecciones y bloques, clases y herencia y tests unitarios.
- Correcto uso de recursos del lenguaje, como los métodos predefinidos disponibles para los distintos tipos de objetos o el atajo `property`.
- Prolijidad y legibilidad del código presentado.

## Juanita R. Ebelde y la economía de la atención

Juanita R. Ebelde está intentando reducir el tiempo que pasa con el celular. Sin embargo, pronto descubre que no puede simplemente apagarlo: necesita utilizar algunas aplicaciones para cursar en la UNAHUR, trabajar y mantenerse en contacto con sus afectos. Además, están aquellas que utiliza por entretenimiento y que parecen estar diseñadas para que nunca quiera cerrarlas.

Juanita quiere llevar un registro de las aplicaciones que utiliza, cómo afectan su nivel de energía y adicción, y qué rendimiento o poder terminan generando para sus dueños.

---

## Las aplicaciones

De cada aplicación se conoce su poder de retención (valor fijo medido en minutos por sesión), su dueño y la cantidad de usuarios activos mensuales. Los dueños posibles para este modelo reducido son Peter Monthiel y Larry Página, dos empresarios muy reconocidos.

Toda app puede:
- Cambiar su dueño en cualquier momento por un nuevo dueño específico dado. Esto a su vez provoca que el nuevo dueño adquiera esta aplicación. Cuando esto sucede, si se trata de Peter Monthiel, suma a su poder (valor que inicia en 30) el valor del poder que le otorga a él (ver más abajo) la app en cuestión. Si se trata de Larry, no hace nada.
- Responder si es inevitable o no, lo depende de qué "tipo" de app se trate.
- Responder el poder que otorga a un dueño específico dado. Esto se calcula sumando el valor de rentabilidad de apps de dicho dueño y 100 si la cantidad de usuarios activos es mayor a 1000, si no, 50. Si el dueño dado es Peter, la rentabilidad se calcula como su poder + 10, mientras que si es Larry, el valor es 20.
- Decir su impacto energético, que equivale al doble de su poder de retención.
- Usar a una persona específica dada, lo que provoca que la persona descuente de su energía el valor del impacto energético de la app.
- Indicar si es adictiva o no. Una app es adictiva cuando su impacto energético es menor que 5 veces la rentabilidad de apps de su dueño.

>Nota: Tener en cuenta para su modelado los posibles cambios de requerimientos. Hoy se trata de dos únicos dueños, pero mañana podrían ser tres únicos dueños, y pasado 1 millón. El modelo de app que usted escriba debería seguir sirviendo de solución para cualquier cantidad de dueños sin hacer cambios (escalabilidad).

Toda aplicación pertenece a alguna categoría de las siguientes (no se puede crear una "genérica"):

### Red social
Son aplicaciones orientadas al entretenimiento y al consumo constante. De toda red social se conoce su coeficiente de adicción, que debe indicarse al crearla. Además tener en cuenta:
- Una red social es inevitable si es adictiva y el poder de su dueño supera las 30 unidades.
- Se consideran adictivas si su coeficiente de adicción es mayor a cero.
- Debe poder responder si es masiva, lo que sucede cuando supera los 2000 usuarios activos mensuales.
- Cuando usa a una persona, luego de comportarse como cualquier aplicación, suma 1 a los usuarios activos mensuales y finalmente indica a la persona que libere dopamina (con un valor igual al producto entre su poder de retención y coeficiente de adicción). 

### Herramientas de trabajo
Son aplicaciones de uso institucional o laboral.
- Son siempre inevitables.
- El poder que otorgan a un dueño es un 10% más que el que otorga cualquier aplicación.
- Son adictivas solo si cumplen la condición general de toda app, y además su poder de retención es de al menos 30.
- Tienen la capacidad especial de poder actualizar su cantidad de usuarios activos mensuales a un valor específico dado cuando se requiera.

---

## Juanita y la gestión de las apps en su smartphone

Juanita conoce su porcentaje de adicción (que arranca en 10) y su energía (que arranca en 200). También lleva registro de las aplicaciones que tiene instaladas en su celular. Ella puede:

- Decir si está feliz, lo que sucede cuando puede levantar la cabeza y su porcentaje de adicción es de al menos 20.
- Liberar dopamina con un valor específico dado, lo que suma dicho valor a su porcentaje de adicción. Notar que como todo porcentaje, no puede superar el 100%.
- Descontar un valor específico dado de su energía, lo que hace...eso. Su energía nunca puede ser menos de 0.
- Abrir una aplicación específica dada, lo que indica a dicha app que la use a ella.
- Instalar una colección de aplicaciones en su celular (es decir, las agrega a su registro).
- "Ser un NPC por un rato". Juanita dice que cuando abre todas las apps que tiene instaladas, se siente como si fuera un non-playable character (NPC).
- Responder si puede o no levantar la cabeza. Puede levantar la cabeza cuando ninguna aplicación que tiene instalada es inevitable.
- Listar el impacto energético de todas las apps instaladas.
- Indicar el mayor impacto energético entre los de las apps instaladas.
- Decir el valor de la sumatoria de los impactos energéticos de todas sus aplicaciones instaladas.
- Responder una lista con aquellas aplicaciones cuyo poder de retención supere un valor específico dado.

### Requerimiento para punto extra (opcional)

- Indicar el coeficiente de saturación, que es el producto entre los valores de impacto energético de cada aplicación instalada.

---

## Tests mínimos

Dadas dos redes sociales:
- Una con poder de retención 30, dueño Peter Monthiel, 2000 usuarios activos mensuales y coeficiente de adicción de 0.5
- Otra con poder de retención 10, dueño Larry Página, 300 usuarios activos mensuales y coeficiente de adicción de 0.5

Probar:

1. Si Juanita instala ambas redes sociales, el impacto energético total es 80.
2. Si Juanita instala ambas redes sociales y luego decide 'ser npc por un rato', entonces la primera red social es masiva.
3. Si Juanita instala ambas redes sociales y luego decide 'ser npc por un rato', entonces no está feliz.
4. Dada una nueva herramienta de trabajo (poder de retención 30, dueño Larry y 800 usuarios), si la misma luego cambia sus usuarios a 1200 y su dueño a Peter, entonces la rentabilidad de apps de este último es 194.
5. Una herramienta de trabajo con poder de retención 30, dueño Peter y 500 usuarios es adictiva.

---
