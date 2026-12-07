# Ficha de contexto: artículo sobre detección de IA (421.news)

Esta ficha sigue la plantilla de «La escritura en tiempos de IA» (Vilar y Maldonado, 421, 2026): macroestructura, relevancia, materiales y estilo. Lo que está marcado como **[PROPUESTA]** lo propuso Claude y el autor tiene que validarlo.

## Datos del encargo

- **Medio:** 421.news, sección tecnología
- **Autor:** Mariano Vilar
- **Extensión:** unas 2000 palabras (≈ 9-10 min de lectura)
- **Documento de trabajo:** [421 - Vilar - Detección de IA](https://docs.google.com/document/d/16InpcDd5P_SA9Odebcz43fBFJzTwXZYQgpui2DukXUs/edit) (vacío al 7/12/2026)
- **Preguntas guía:** ¿Cómo evolucionó la detección de IA? ¿Realmente funciona? ¿Qué tan importante es detectar la IA?

## 1. Macroestructura [PROPUESTA]

Tesis posible: *un detector no lee un texto, estima una probabilidad, y el problema no es solo técnico sino de qué decisión se toma con ese número.* La pregunta «¿es IA?» suele tapar la pregunta «¿qué queremos saber de quien escribió?».

1. **Apertura (≈200 p.):** una escena concreta: un docente frente a un «87 % IA», o el ejercicio de clase de pasar tres textos (uno propio, uno generado y uno híbrido) por un detector. Se plantea la pregunta.
2. **Un problema viejo con ropa nueva (≈300 p.):** estilometría desde el siglo XIX y atribución de autoría. Diferencia con un benchmark: el benchmark tiene clave de respuestas; el detector no, porque solo está el texto.
3. **Tres generaciones (≈500 p.):**
   - Perplejidad: la hipótesis de que lo generado es «previsible». El clasificador de OpenAI se lanzó en 2023 y se retiró meses después por baja precisión.
   - Clasificadores supervisados (GPTZero, Originality.ai, Turnitin) y el problema del *domain shift*: «un detector entrenado con los modelos de ayer mide los modelos de ayer».
   - Detectores neuronales actuales (Pangram: *mirror prompts*, *hard negative mining*, la categoría de «texto asistido»).
4. **La otra vía: marcas de agua (≈300 p.):** SynthID, y la marca de Anthropic desde agosto de 2026 junto con C2PA. Límites: acceso restringido (*private preview*), no todos los modelos la llevan, no sobrevive a reescritura ni traducción. Además, una marca prueba que Claude procesó el texto, no que lo escribió.
5. **¿Funciona? (≈350 p.):** falsos positivos y a quién afectan (Liang et al. 2023: 61 % de las redacciones TOEFL de no nativos marcadas como IA). Umbral de decisión. Texto híbrido. Para el español, menos datos de entrenamiento. «Cabe destacar» no prueba nada.
6. **¿Importa? (≈300 p.):** depende de para qué. En educación, el detector como «ciudad letrada estadística» (González-Patiño); conviene evaluar el proceso, no el producto. Autoría como *auctoritas*: responder por lo que se firma, no tipearlo (Vilar y Maldonado). Generar es barato y verificar no (Carrone).
7. **Cierre (≈100 p.):** volver a la escena inicial. «La pregunta no es si el detector acierta, sino qué decisión tomaríamos con su resultado.»

## 2. Relevancia en contexto [PROPUESTA]

- **Lector de 421:** curioso y culto, no especialista. Le interesa la tecnología con mirada cultural y política.
- **Momento:** diciembre de 2026. Las marcas de agua acaban de llegar (Anthropic, agosto de 2026), los detectores comerciales se venden a docentes y la sensación de aceleración es general (Carrone, noviembre de 2026).
- **Lo que aporta esta nota:** la mirada de alguien que enseñó el tema en la UBA y probó detectores con estudiantes. Además, la conexión entre detección y benchmarks: dos problemas de clasificación, pero solo uno tiene clave de respuestas.
- **Diálogo con 421:** cierra un arco con las notas de González-Patiño (universidad) y de Vilar y Maldonado (autoría). Conviene enlazarlas.

## 3. Materiales

### Slides propio: «CUEX 2026 · Benchmarks y detección de IA» (UBA, Dr. Mariano Vilar)
[Enlace](https://docs.google.com/presentation/d/1BeY6y_uQt5YvHACuqhoR46Ijy-1zhCW5sTG7YHq5rFQ/edit). Bloque 3 (detección), lo más útil:

- **Dos preguntas distintas:** el benchmark pregunta qué puede hacer el modelo (hay clave). El detector pregunta de dónde viene el texto (no hay clave: «la categoría verdadera casi nunca es accesible»). «Un detector no lee el texto para descubrir una intención artificial: estima una probabilidad.»
- **Estilometría:** desde el siglo XIX mide la frecuencia de palabras, la longitud de las oraciones y las palabras funcionales. «Un texto no tiene solamente significados: tiene regularidades.» La detección hereda el problema de la atribución de autoría.
- **Del rasgo elegido al rasgo aprendido:** reunir, etiquetar, entrenar, estimar. El investigador deja de elegir los rasgos.
- **1.ª generación, la perplejidad:** un texto humano puede ser previsible y uno generado puede no serlo si se edita. OpenAI lanzó su clasificador en 2023 y lo retiró por baja precisión.
- **2.ª generación, los clasificadores:** GPTZero, Originality.ai y Turnitin. El problema es la generalización (*domain shift*). «Cada versión nueva de un modelo generativo degrada en silencio al detector.»
- **Qué mira un detector:** rasgos léxicos, patrones estilísticos, sintaxis y embeddings. «Ninguna expresión es exclusiva de la IA: "cabe destacar" no prueba nada.»
- **Embeddings:** ejemplo de dos textos sobre la Revolución francesa con vocabularios distintos y la misma organización argumentativa.
- **Pangram:** *mirror prompts* y *hard negative mining*. Distingue texto humano, generado y asistido. Lo público describe el enfoque, no la arquitectura.
- **Precios:** Pangram 20 USD/mes, GPTZero 13 USD/mes, QuillBot 4 USD/mes (todos con pruebas gratis).
- **Marcas de agua:** la detección indirecta infiere la procedencia; la marca de agua altera la selección de tokens durante la generación. SynthID (Google) solo se detecta si el generador la incorporó.
- **Anthropic:** desde agosto de 2026 los modelos nuevos de Claude marcan el texto, y los archivos llevan C2PA. La marca resiste el copiar y pegar y algo de edición, pero no una reescritura ni una traducción. Una marca detectada indica que Claude *procesó* el texto (también marca correcciones, traducciones y resúmenes); su ausencia no prueba nada. La detección está en *private preview* para reguladores, medios, verificadores, investigadores y educación: el docente común no puede consultarla. El Claude Content Checker es gratuito para C2PA. Opus 4.6, Opus 4.5, Sonnet 4.5 y Haiku 4.5 no tienen marca de texto.
- **Cuatro distinciones:** estilometría, clasificador supervisado, detector neuronal y *watermarking*. «Son indicios sujetos a error, no pruebas de autoría. Y un falso positivo recae sobre un estudiante concreto.»
- **Ejercicio D:** un texto propio, uno generado y uno híbrido. «La pregunta no es si el detector acierta, sino qué decisión tomaríamos con su resultado.»
- **Del bloque de benchmarks (útil para la analogía):** validez de constructo, Goodhart y comprensión Potemkin (Mancoridis et al. 2025). La estilometría casera del benchmark mide la densidad de «no es X, es Y» y de los dos puntos cada 500 palabras.
- **Glosario:** umbral de decisión, falso positivo y negativo, *fingerprinting*, texto asistido.

### Art. 1: González-Patiño, «Inteligencia artificial en la universidad: ampliación de la brecha entre enseñar y aprender» (421, 21/10/2026)
https://www.421.news/es/inteligencia-artificial-universidad/

- Tesis: la IA es «una radiografía», no un terremoto. Produce a coste casi cero «prosa académica fluida y verosímil» y deja a la vista una crisis previa entre enseñar y aprender.
- HEPI/Kortext (2026): 95 % de los estudiantes usa IA y 94 % la usó en trabajos evaluados, pero solo un 12 % pegó texto generado. El 61 % la usa para que le expliquen conceptos.
- Tres trincheras (ruptura, resistencia y hype) con un mismo supuesto: que antes las tareas certificaban aprendizaje. **La resistencia incluye «prohibiciones, detectores, cartas abiertas y vuelta al examen manuscrito».**
- **Sobre los detectores:** Liang et al. (*Patterns*, 2023) pasaron 91 redacciones TOEFL de no nativos por 7 detectores: el 61,22 % fue marcado como IA, mientras que las de estudiantes estadounidenses de 8.º grado se clasificaron casi sin error. «Los detectores castigan la prosa predecible… Penalizan a quien escribe fuera del registro dominante y absuelven a quien domina el canon.»
- «Ángel Rama llamó "ciudad letrada"… El detector es su versión estadística.» «Vigilar por vía de la sospecha lingüística reproduce las jerarquías de clase, de origen y de lengua materna.» Para quien escribe en español es «un problema de ciudadanía académica».
- Circuito cerrado: en los datos de Anthropic, cuando los docentes usan IA para evaluar, el 48,9 % de las veces delegan la corrección de forma automatizada. Entre el 6,5 % y el 16,9 % del texto de las revisiones en congresos de IA y al menos el 13,5 % de los resúmenes biomédicos de 2024 pasaron por un LLM.
- Universidad a distancia: «en lugar de perseguir, se animaba a pensar más en el proceso que en el producto».
- Illich: la escuela confunde «la fluidez con la capacidad de decir algo nuevo». Un LLM es «fluidez sin más».

### Art. 2: Vilar y Maldonado, «La escritura en tiempos de IA: componer en vez de tipear» (421, 5/11/2026)
https://www.421.news/es/escribir-en-tiempos-de-ia/

- Agente (*agere*) frente a autor (*auctor*/*auctoritas*): ser autor es poder decir «esto lo sostengo yo». La IA separa por primera vez con claridad ambas dimensiones.
- El autor como compositor y director de orquesta. «La responsabilidad autoral no se diluye con la delegación, se intensifica.»
- Tics de los LLM: «abusan de las construcciones adversativas (no es esto, sino esto otro), de… los guiones largos y los dos puntos». Pero «no son raros de encontrar en seres humanos». **Esto conecta directo con por qué los rasgos superficiales no prueban nada.**
- Los LLM son buenos en el pensamiento convergente y flojos en el divergente: son «el común denominador de la escritura».
- Riesgo: «Dirigir una orquesta sin haber tocado nunca un instrumento».
- Útil para el cierre: si la autoría es responsabilidad y no tipeo, la pregunta «¿lo escribió una IA?» pierde centralidad frente a «¿quién responde por esto?».

### Art. 3: Carrone, «Noviembre de 2026: el mes en que se aceleró la historia» (421, 26/11/2026)
https://www.421.news/es/noviembre-de-2026-el-mes-en-que-se-acelero-la-historia/

- Crónica de noviembre de 2026: Gemini 4 Neon, salida a bolsa de Anthropic, Inkling 2 Mini (pesos abiertos en una PC), hipótesis de Riemann verificada en Lean, entre otros.
- **«Generar se volvió barato. Verificar, no.»** Se puede usar como marco: la detección es un intento de verificar procedencia en un mundo de generación barata.
- **Anisocronía civilizacional:** las instituciones se adaptan más lento que la tecnología. Por ejemplo, «un detector entrenado con los modelos de ayer».
- Los modelos de pesos abiertos que corren en una PC (Inkling 2 Mini) **no llevan marcas de agua de proveedor**, lo que limita el *watermarking* como solución general (inferencia nuestra, no del artículo).
- Uso sugerido: una o dos referencias para dar contexto de época, no más.

### Pendiente o a verificar
- Cifras y fechas clave antes de publicar: el retiro del clasificador de OpenAI (julio de 2023; se recuerda que detectaba ≈26 % de los textos de IA), Liang et al. y los detalles de la marca de Anthropic (fuente: documentación oficial).
- ¿Hay estudios recientes (2025-2026) sobre la precisión de Pangram, GPTZero o Turnitin en español?
- ¿Usar resultados propios del ejercicio D de la clase como anécdota?

## 4. Estilo (observado en 421)

- Ensayo de divulgación con voz de autor, en **primera persona** y con anécdotas propias (Carrone en Cariló, González-Patiño como publicitario).
- Español rioplatense: voseo («podrías copiarle», «ponete a escribir») y algún coloquialismo puntual («tampoco nos hagamos los boludos»).
- Párrafos largos y argumentativos, **subtítulos** cada 400-600 palabras y **frases destacadas** (pull quotes) que repiten una frase del cuerpo.
- Referencias cultas cruzadas con la cultura pop y la tecnología: Borges, Bourdieu, Rama, Illich, Factorio, Game of Thrones.
- Cifras con fuente nombrada en el texto (autor, revista y año), sin notas al pie.
- Enlaces internos a otras notas de 421.
- **Evitar los tics que la propia nota discute:** pocas construcciones «no es X, es Y», pocos dos puntos y guiones largos, nada de «cabe destacar». La nota debería poder pasar la estilometría casera del benchmark.
