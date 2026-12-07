# Ficha de contexto: artículo sobre detección de IA (421.news)

Esta ficha sigue la plantilla de «La escritura en tiempos de IA» (Vilar y Maldonado, 421, 2026): macroestructura, relevancia, materiales y estilo. Lo que está marcado como **[PROPUESTA]** lo propuso Claude y el autor tiene que validarlo.

## Datos del encargo

- **Medio:** 421.news, sección tecnología
- **Autor:** Mariano Vilar
- **Extensión:** unas 2000 palabras (≈ 9-10 min de lectura)
- **Documento de trabajo:** [421 - Vilar - Detección de IA](https://docs.google.com/document/d/16InpcDd5P_SA9Odebcz43fBFJzTwXZYQgpui2DukXUs/edit) (vacío al 7/12/2026)
- **Preguntas guía:** ¿Cómo evolucionó la detección de IA? ¿Realmente funciona? ¿Qué tan importante es detectar la IA?

## 1. Macroestructura (acordada con el autor el 7/12/2026)

**Tesis:** la detección técnica de la IA no es el problema central. Lo importante es redefinir nuestros objetivos y criterios de relevancia en el mundo de la escritura que se está abriendo. Para que la tesis no dependa de cuánto falle Pangram, conviene que se sostenga aun con un detector perfecto. La marca de agua de Anthropic sirve de ejemplo: detecta que Claude *procesó* un texto, no quién responde por él.

El autor escribe; Claude completa información y redacta transiciones cuando se le pide.

1. **¿Qué revela un texto? (≈450 p.)**
   - La lectura indicial busca connotaciones, sentidos ocultos e ideología implícita. Pero también se lee para atribuir autoría o denunciar lo apócrifo.
   - Lorenzo Valla y la *Donación de Constantino* (1440): detecta un anacronismo, un latín que el documento no podía tener.
   - Ginzburg, «Spie» (1979), y Morelli, que atribuía pinturas por orejas y uñas: los detalles que el autor hace sin pensar. Es la misma lógica de la estilometría con palabras funcionales.
   - Estilometría digital. Quizás un gráfico de *stylo* (R), pero queda **en pausa** hasta tener un bosquejo más avanzado.
   - El giro: la pregunta ya no es *qué* humano escribió el texto, sino *si* lo escribió un humano.
   - El autor quiere empezar por la teoría; no hace falta otro gancho.
2. **Breve historia de los detectores (≈400 p.)**, a partir del Slides:
   - perplejidad y el clasificador de OpenAI (2023);
   - clasificadores supervisados y *domain shift*;
   - detectores neuronales (Pangram: *mirror prompts* y *hard negatives*);
   - marcas de agua (SynthID; Anthropic con C2PA).
3. **¿Funciona de hecho Pangram? (≈450 p.)** Con **experimentos propios** y resultados mixtos (ver el diseño abajo). Para el contexto: TextGuard no es Pangram, falsos positivos frente a falsos negativos, textos cortos frente a largos, Liang et al. 2023 frente a las cifras que reporta la empresa.
4. **¿Queremos detectar IA? (≈700 p.)** Queda como sección única hasta escribirla; quizás después se divida.
   - El caso Almadía y la lectura de Brunella: el mejor «detector» fue una lectora con criterio, y lo que detectó fue mala literatura. ¿Buscamos detectar IA o detectar calidad?
   - Enseñanza: allí el esfuerzo importa y conviene evaluar el proceso, no el producto (González-Patiño; Bastani et al. 2025).
   - El mundo académico-científico, más dudoso: allí importa la validez de los resultados. «Generar se volvió barato. Verificar, no» (Carrone).
   - **Cierre con la distinción entre agentividad y *auctoritas*** (Vilar y Maldonado 2026). Un detector, en el mejor de los casos, informa sobre la *agentividad*, es decir, quién o qué produjo materialmente el texto. Lo que nos importa socialmente es la *auctoritas*: quién puede decir «esto lo sostengo yo» y responder por ello. De ahí el pedido de redefinir objetivos y criterios de relevancia.

### Diseño de los experimentos de la sección 3 [PROPUESTA]

Corpus en tres categorías, como el ejercicio D del Slides, más variables de control:

| Categoría | Fuente | Qué se espera |
|---|---|---|
| Humano | Textos de alumnos (con consentimiento y anonimizados) | ¿Hay falsos positivos? |
| Generado | Textos producidos para la ocasión, con las mismas consignas que los alumnos; en lo posible con dos o tres modelos distintos | ¿Hay falsos negativos? ¿Cambia algo entre modelos? |
| Humano corregido con IA | Textos propios del autor revisados con IA | ¿Qué hace el detector con el caso híbrido, que es la categoría más interesante? |

- **Variables a cruzar:** la extensión (un párrafo frente a un texto completo, porque Pangram declara rendir peor con textos cortos) y, si da el tiempo, una versión generada y luego editada a mano.
- **Registro:** la categoría y el porcentaje que devuelve Pangram para cada texto. Si se puede, contrastar con GPTZero para el punto «no todos los detectores son iguales».
- **Para el artículo:** no hace falta estadística formal. Bastan una tabla chica o dos o tres casos contados con detalle, y la honestidad sobre el tamaño de la muestra.
- **Cuidado:** subir textos de alumnos a un servicio externo requiere su consentimiento. Pangram dice en su política que no entrena con lo que se analiza, pero conviene mencionarlo en la nota.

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

### Art. 4: «acerca de la situación del intelectual latinoamericano» (Substack *Qué vergüenza*, firma «brunella», 7/11/2026, con nota agregada el 10/11)
https://www.queverguenza.com/p/acerca-de-la-situacion-del-intelectual

**El caso Almadía.** *El País* publicó que la novela premiada *Donde el agua trabaja*, de David Silva Rojas, había sido escrita en un 99 % por IA según Pangram. Pangram también dio 97 % IA para una entrevista del autor, 80 % para un ensayo sobre la génesis de la novela y 83 % para el post en el que se defendía. Almadía ratificó el premio con «criterios humanos», sin publicar los materiales que examinó.

**La autora:** peruana, con familia de Ayacucho e Ica, y periodista de tecnología en San Francisco. Defiende a Pangram y critica la reacción de los escritores latinoamericanos («ignorancia», «oscurantismo», comparable al movimiento antivacunas).

**Argumentos sobre la detección (centrales para la nota):**
- Las capturas virales de «Frankenstein marcado como IA» venían de **TextGuard**, no de Pangram. Según una investigación de AFP, TextGuard marca textos humanos como IA para después cobrar por «humanizarlos». El argumento: no todos los detectores son iguales.
- **Falsos negativos y falsos positivos:** mostrar textos de IA que Pangram no detecta no prueba que acuse a humanos. Los falsos negativos son mucho más fáciles de fabricar.
- **Cifras de Pangram:** 0,37 % de falsos negativos y 0,0090 % de falsos positivos en pruebas internas «validadas por observadores externos». La *model card* 4.1 reporta 0,0026 % de falsos positivos en español. Son cifras de la empresa y conviene leerlas como tales.
- Juan Francisco Herrerías pasó por Pangram *Frankenstein*, un ensayo de Patricio Pron, una antología «de robot» y una entrevista de Teresita Antazú. Todos salieron humanos menos el texto de Silva Rojas.
- La autora sostiene que Pangram no discrimina a quienes escriben en otro idioma que el inglés ni a escritores racializados, y que los sesgos de los detectores de primera generación «no se pueden extrapolar sin más» a una metodología distinta. **Esto choca de frente con González-Patiño (Liang et al. 2023): es la tensión más rica para el artículo.**
- Límites que admite: le va mucho peor con textos cortos, es fácil burlarlo con un poco de esfuerzo y puede crear una «mentalidad de caza de brujas» (Kelsey Piper).
- Pangram no cuenta guiones ni «no es X, es Y»: entrena con textos humanos y artificiales sobre los mismos temas y luego reentrena con los casos difíciles (coincide con el Slides). En el caso de *El País* se analizó la novela completa, lo que hace mucho menos probable un falso positivo.
- La frase con que cierra la nota del 10/11: «me alegra que hayamos pasado de discutir si los detectores funcionan a discutir en qué textos funcionan».

**Lectura estilística (útil para contrastar intuición y detector):**
- La fórmula «No es X. Es Y» aparece casi treinta veces: «No cura. Sostiene.» «No es pánico. Es urgencia.»
- «Cuerpo» aparece 86 veces. Predominan la parataxis y las oraciones de cinco palabras o menos: «un piano con una sola tecla».
- La autora cree que el texto no fue «inventado» por la IA sino «ensamblado, pulido y barnizado por ella». Es la categoría de **texto asistido**, justo la más difícil de decidir.
- Afirma que con el uso «no consigues olvidar el sonido de su voz». Es la detección por intuición como otra vía.

**Casos comparables:**
- Thélyson Orélien (francés): se confirmó que usó IA y Éditions du Boréal rompió con él.
- Jamir Nazir (inglés): el comité mantuvo el premio pese a los indicios. En ninguno de los dos casos el jurado publicó su investigación.
- Gallimard pasa los borradores finales por Pangram.

**Tesis cultural:** las tres obras premiadas comparten clichés (migración, agua, territorio, mujer; «la naturaleza recuerda»). Para la autora, la IA «vino a literalizar» una literatura identitaria de cartón, el «racismo benevolente» o *soft bigotry of low expectations*.

**Cómo usarlo:** es el **caso testigo ideal para abrir** el artículo. Es reciente, latinoamericano y en español, y reúne todas las preguntas de la nota: si funciona (Pangram contra TextGuard), qué tipo de error importa (falso positivo o negativo), el texto asistido, y quién decide y con qué evidencia (jurados que no publican lo que examinaron). Además, permite poner en diálogo dos posiciones que publicó o citó el ecosistema de 421: detectores sesgados (González-Patiño) frente a detectores confiables (este ensayo).

### Pendiente o a verificar
- Cifras y fechas clave antes de publicar: el retiro del clasificador de OpenAI (julio de 2023; se recuerda que detectaba ≈26 % de los textos de IA), Liang et al. y los detalles de la marca de Anthropic (fuente: documentación oficial).
- ¿Hay estudios recientes (2025-2026) sobre la precisión de Pangram, GPTZero o Turnitin en español? El ensayo de *Qué vergüenza* enlaza un estudio externo sobre ficción en inglés y la *model card* 4.1 de Pangram: conviene leer ambos.
- Caso Almadía: ver la nota original de *El País*, el comunicado de Almadía y el artículo de Herrerías. Confirmar el nombre real de la autora del Substack antes de citarla.
- ¿Usar resultados propios del ejercicio D de la clase como anécdota?

## 4. Estilo (observado en 421)

- Ensayo de divulgación con voz de autor, en **primera persona** y con anécdotas propias (Carrone en Cariló, González-Patiño como publicitario).
- Español rioplatense: voseo («podrías copiarle», «ponete a escribir») y algún coloquialismo puntual («tampoco nos hagamos los boludos»).
- Párrafos largos y argumentativos, **subtítulos** cada 400-600 palabras y **frases destacadas** (pull quotes) que repiten una frase del cuerpo.
- Referencias cultas cruzadas con la cultura pop y la tecnología: Borges, Bourdieu, Rama, Illich, Factorio, Game of Thrones.
- Cifras con fuente nombrada en el texto (autor, revista y año), sin notas al pie.
- Enlaces internos a otras notas de 421.
- **Evitar los tics que la propia nota discute:** pocas construcciones «no es X, es Y», pocos dos puntos y guiones largos, nada de «cabe destacar». La nota debería poder pasar la estilometría casera del benchmark.
