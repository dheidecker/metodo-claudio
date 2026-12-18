# Práctica con subagentes de código: roles con nombre de puesto vs. subagentes por tarea/contexto (2025-2026)

Notas de investigación. Fecha de corte: 2026-12-18. Las citas van en su idioma original. Etiquetas: **[MEDICIÓN]** = hay números con método declarado; **[VENDOR]** = números del propio proveedor sin método publicado; **[ANÉCDOTA]** = experiencia personal o comentario; **[DOC]** = documentación oficial.

## 1. ¿Qué dicen practicantes conocidos sobre subagentes con persona («you are a senior engineer») frente a subagentes definidos por tarea, herramientas y contexto?

### Takeaway
Ninguna voz de referencia que haya encontrado defiende los roles con nombre de puesto como mecanismo de calidad. Anthropic (documentación de Claude Code), Cognition, HumanLayer y Simon Willison describen los subagentes por **lo que aíslan**: contexto, herramientas, paralelismo y una revisión sin sesgo. La documentación actual de Claude Code dice expresamente que delegar la misma tarea a un subagente «doesn't make the answer any better». El único matiz a favor de los roles es menor: la documentación de prompting de Anthropic aún dice que un rol en el system prompt «focuses Claude's behavior and tone», y algunos usuarios dicen que el rol les sirve para fijar fronteras.

### Cited Findings
- **[DOC] Anthropic, Claude Code «Best practices» (página actual, sin fecha; menciona Opus 5.5, así que es de finales de 2026).** En la tabla de consejos viejos que ya no hacen falta: «Delegate to a subagent for a better answer → Handing the same task to a subagent doesn't make the answer any better. A fresh reviewer does help, because it hasn't seen your reasoning, which is a different thing from delegating.» — [Claude Code best practices](https://code.claude.com/docs/en/best-practices)
- **[DOC] La misma página, en la tabla:** «Use subagents to protect your context window → Running out of context is rarely the problem anymore [1M-token window + auto-compaction]. Subagents are still great for parallel work, keeping noisy output out of your way, and independent review, but each of those costs extra tokens.» — [Claude Code best practices](https://code.claude.com/docs/en/best-practices)
- **[DOC] La misma página, sección «Know what subagents cost».** Los subagentes rinden en cuatro casos: trabajo independiente en paralelo, mantener fuera salida larga (tests, búsquedas amplias), «a reviewer that hasn't seen how the code was written» y dar «fewer tools than the main session has». También: «by default it's the same model (or a smaller one) on the same task. You get parallelism or a fresh pair of eyes out of it, but not a smarter answer». Y además: «a fresh subagent first has to gather context your conversation already had, so it can end up *slower*». — [Claude Code best practices](https://code.claude.com/docs/en/best-practices)
- **[DOC] El ejemplo de rol que da la propia documentación es por función, no por puesto.** `.claude/agents/reviewer.md` lleva `tools: Read, Grep, Glob` y el cuerpo dice «You're reviewing code you didn't write. Compare the changed files against the spec… report only the gaps that affect correctness. Skip style.» La restricción de herramientas es «enforced by Claude Code rather than requested in a prompt». — [Claude Code best practices](https://code.claude.com/docs/en/best-practices)
- **[DOC] Matiz en contra.** La guía de prompting de Anthropic para los modelos actuales (incluye Opus 5.5 y Fable 5.2) sigue teniendo la sección «Give Claude a role»: «Setting a role in the system prompt focuses Claude's behavior and tone for your use case. Even a single sentence makes a difference.» El ejemplo es «You are a helpful coding assistant specializing in Python.» — [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)
- **[DOC] La misma guía, sección «Subagent orchestration».** Los modelos recientes «orchestrate subagents natively… do so proactively without requiring explicit instruction». Avisa del exceso: Opus 4.6 y Opus 5 delegan de más («might spawn subagents for code exploration when a direct grep call is faster»). El prompt de ejemplo para frenarlos define cuándo delegar por la forma de la tarea, no por el rol: «Use subagents when tasks can run in parallel, require isolated context, or involve independent workstreams that don't need to share state. For simple tasks, sequential operations, single-file edits… work directly rather than delegating.» — [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)
- **[ANÉCDOTA] Boris Cherny (creador de Claude Code), hilo del 2 de enero de 2026.** Dice: «Claude Code works great out of the box, so I personally don't customize it much.» Usa «a few subagents regularly», con nombres de tarea (code-simplifier, que simplifica al terminar; verify-app, que prueba de punta a punta) y los describe como automatizaciones de flujos que repite en casi todos los PR. Lo que más valora es la verificación: «give Claude a way to verify its work… it will 2-3x the quality of the final result» (estimación suya, sin método). Los errores van a un CLAUDE.md compartido: «Anytime we see Claude do something incorrectly we add it to the CLAUDE.md». — [Hilo en Threadreader](https://threadreaderapp.com/thread/2007179832300581177.html); contexto en [VentureBeat](https://venturebeat.com/technology/the-creator-of-claude-code-just-revealed-his-workflow-and-developers-are)
- **[ANÉCDOTA/VENDOR] Walden Yan (Cognition), «Don't Build Multi-Agents», 12 de junio de 2025.** El problema de fondo es que con varios agentes las decisiones quedan dispersas y el contexto no se comparte bien («Share full context… Actions carry implicit decisions»). Por defecto descarta las arquitecturas que violan esos principios. — [Cognition](https://cognition.ai/blog/dont-build-multi-agents)
- **[VENDOR] Walden Yan, «Multi-Agents: What's Actually Working», 22 de abril de 2026.** Lo que funciona: sistemas donde «multiple agents contribute intelligence to a task while writes stay single-threaded». Los patrones concretos son un bucle de código y revisión (Devin + Devin Review), un «smart friend» (un modelo fuerte consultado por otro) y un esquema manager/hijos («map-reduce-and-manage»). Los subagentes de solo lectura «mostly resemble tool calls rather than true multi-agent collaboration». Los enjambres de escritores en paralelo son «mostly a distraction». A los agentes los define por su función, y descarta como truco «gimmicky techniques like "you're a senior software engineer"». — [Cognition](https://cognition.com/blog/multi-agents-working)
- **[ANÉCDOTA] Dex Horthy (HumanLayer), charla «No Vibes Allowed / Context engineering for complex codebases», AI Engineer Code, 2025.** Según el resumen oficial de la charla, los subagentes son un mecanismo para controlar el contexto, no roles organizacionales simulados. No encontré la cita literal; la versión más contundente («not a cute way to give your agent a "security expert" persona») es de un comentarista. — [AI Engineer](https://ai.engineer/talks/rmvDxxNubIg-context-engineering-for-complex-codebases); [Substack secundario](https://anthonymaio.substack.com/p/context-is-the-only-lever)
- **[ANÉCDOTA] Simon Willison (2025).** Sus entradas sobre sub-agentes siempre los tratan como trabajadores con su propio contexto, nunca como personas. Sobre el «Context Quarantine» de Drew Breunig (29 de junio de 2025) escribe: «I've called this sub-agents in the past». Cita a Jesse Vincent (Superpowers, 10 de octubre de 2025): «uses subagents to manage token-heavy stuff, including all the actual implementation». Tras el artículo de Anthropic sobre su sistema de investigación (14 de junio de 2025): «OK, I'm sold on multi-agent LLM systems now». — [simonwillison.net/tags/sub-agents](https://simonwillison.net/tags/sub-agents/)
- **[ANÉCDOTA] Armin Ronacher, «Agentic Coding Things That Didn't Work», 30 de julio de 2025.** «Sub-tasks and sub-agents enable parallelism, but you must be careful». Mezclar lecturas y escrituras en tareas paralelas le da problemas, y fuera del trabajo de investigación obtiene malos resultados. Del feature de agentes personalizados dice que no le ha resultado más fácil de usar. Suele rendirle más abrir sesiones nuevas con notas en Markdown, y le funcionan mejor instrucciones claras que prompts preescritos elaborados. — [lucumr.pocoo.org](https://lucumr.pocoo.org/2025/7/30/things-that-didnt-work/)
- **[ANÉCDOTA] Hilo de HN «How to use Claude Code subagents to parallelize development»** (la página da «464 days ago», es decir, alrededor de septiembre de 2025). Comentarios:
  - macrolime: «Make agents for tasks, not roles.»
  - sixhobbits sobre los roles: «the results were pretty bad compared to just using CC with no agent specific instructions».
  - wrs: un prompt de persona «doesn't make it an experienced product manager, it just makes it sound like one».
  - skimojoe: «more theatre then utilty».
  - A favor: peepee1982 dice que los roles facilitan «setting boundaries», y el autor (zachwills) responde «Role based works well in some cases. Task based well in others». — [HN vía hn.nuxt.dev](https://hn.nuxt.dev/item/45181577)

### Inferences
- El consenso entre practicantes y Anthropic se desplazó de «roles especializados» a **«el subagente vale por lo que aísla»**: contexto ruidoso, herramientas restringidas, trabajo paralelo y ojos frescos. El título de puesto no aporta nada medible por sí mismo.
- La documentación de Anthropic no es del todo coherente. La guía de prompting aún recomienda dar un rol. La guía de Claude Code, más reciente y específica para agentes de código, define los subagentes por función y herramientas, y retira «delegar para obtener mejor respuesta». Para subagentes de código pesa más la segunda.
- Lo que conserva valor en un «rol» no es la persona, sino la **frontera** (qué no toca), el **candado de herramientas** y las **trampas del proyecto** que lleva dentro.

### Gaps
- No encontré declaraciones verificables de **Thorsten Ball / Amp, Geoffrey Huntley, Steve Yegge ni Hamel Husain** específicas sobre subagentes con persona. Con el presupuesto de búsqueda no di con fuentes primarias, así que no las cito.
- No pude ver la cita literal de Horthy (la charla es un video); solo el resumen oficial.
- Del equipo de Cursor no encontré nada específico sobre personas en subagentes.

## 2. Evidencia de que las colecciones tipo «awesome-claude-code-subagents» (más de 100 personas) ayudan o perjudican

### Takeaway
La evidencia es anecdótica pero coincide en lo mismo. Con muchos agentes de descripción parecida, el orquestador enruta mal o deja de delegar, los resultados que vuelven rellenan el contexto que se quería proteger, y los agentes definidos por nombre de puesto quedan sin usar. No encontré ninguna medición controlada sobre el tamaño de las colecciones.

### Cited Findings
- **[ANÉCDOTA con rúbrica] Suraj Khaitan, «I Built 100 Claude Code Subagents. These Are The 12 That Actually Earn Their Context»**, DEV Community, publicado el 5 de julio (la página no muestra el año; por las cifras citadas de estrellas, probablemente 2026).
  - Puntuó 100 subagentes (los incorporados, colecciones comunitarias y los suyos) en cinco ejes: precisión de disparo, economía de contexto, higiene de herramientas, ajuste de modelo y uso semanal real. Descartó cerca del 80 %.
  - Problemas que describe: la mayoría «never trigger, collide with each other, and quietly bloat the very context window» que debían proteger. Con descripciones solapadas, Claude elige el agente equivocado o ninguno y hace el trabajo inline. «Ten sharp descriptions beat a hundred vague ones every time.»
  - Su diagnóstico: los agentes «defined by a job title rather than a context-isolation win» quedaban inertes. Tesis central: «A subagent's real product is context isolation, not personality.»
  - Costo: un prompt de persona de 2.000 palabras son unos 2.000 tokens antes de hacer nada.
  - Descartó los especialistas por lenguaje porque el modelo base ya domina esos lenguajes.
  - Sobrevivieron code-reviewer, debugger, test-runner (en Haiku; devuelve «3 tests failed, here's what and why»), security-auditor, architect-reviewer, Explore, performance-engineer, data-scientist, db-reader, docs-writer, incident-responder y orchestrator.
  - — [DEV Community](https://dev.to/suraj_khaitan_f893c243958/i-built-100-claude-code-subagents-these-are-the-12-that-actually-earn-their-context-3b9b)
- **[ANÉCDOTA] Un comentarista del mismo artículo (Skillselion)** dice que con más de unos ocho agentes de descripciones solapadas el router dejó de delegar e hizo el trabajo inline. Añade que un revisor «read-only» con Bash puede igual ejecutar comandos que modifican, así que un hook protege más que la lista de herramientas. — [DEV Community](https://dev.to/suraj_khaitan_f893c243958/i-built-100-claude-code-subagents-these-are-the-12-that-actually-earn-their-context-3b9b)
- **[ANÉCDOTA] Tamaño de las colecciones, según el mismo artículo:** VoltAgent «154+ agents» (22,9k estrellas) y wshobson 194 agentes, 158 skills y 16 orquestadores (37,5k estrellas). Un artículo japonés cuenta 131 o más en 10 categorías y defiende que traen permisos mínimos de herramientas, aunque recomienda revisarlos antes de usarlos en producción. — [DEV Community](https://dev.to/suraj_khaitan_f893c243958/i-built-100-claude-code-subagents-these-are-the-12-that-actually-earn-their-context-3b9b); [ai-heartland](https://ai-heartland.com/agent/awesome-claude-code-subagents/)
- **[ANÉCDOTA] Efecto «teléfono descompuesto» en el traspaso (HN, alrededor de septiembre de 2025):**
  - faangguyindia: los subagentes «suffer from context amnesia during context handouts».
  - CuriouslyC: no reciben el system prompt completo, «including stuff like CLAUDE.md directions», y «If your main Claude instance doesn't give a good handoff to a subagent... shit will go sideways fast».
  - — [HN vía hn.nuxt.dev](https://hn.nuxt.dev/item/45181577)
- **[ANÉCDOTA] MindStudio** afirma que los subagentes no heredan el historial ni los archivos ya cargados, y que los agentes incorporados explore/plan omiten CLAUDE.md. Por eso las reglas clave hay que repetirlas en el encargo. No lo verifiqué contra la documentación. — [MindStudio](https://www.mindstudio.ai/blog/claude-code-prompting-mistakes-personas)
- **[VENDOR] Cognition (22 de abril de 2026):** los agentes hijos suelen suponer que comparten estado con el manager cuando no es así. — [Cognition](https://cognition.com/blog/multi-agents-working)

### Inferences
- La `description` es el único disparador. Por eso el número de agentes y el solape entre descripciones pesan más que la calidad de cada persona: cada agente que se añade puede empeorar el enrutamiento de los demás.
- Las colecciones grandes pagan dos veces: tokens de persona en cada invocación y errores de elección. Lo que sobrevive a una poda se parece a «tarea + herramientas + modelo», no a «puesto».

### Gaps
- No hay mediciones controladas (A/B) del efecto del tamaño de la colección sobre la calidad o el costo. Todo es anecdótico o son rúbricas personales.
- No encontré el hilo de HN dedicado al repositorio VoltAgent.

## 3. Prácticas que se reportan como efectivas

### Takeaway
Las prácticas con más respaldo son seis:
1. Subagentes de solo lectura para investigar y buscar, que devuelvan un resumen corto.
2. Un revisor con contexto fresco que solo ve el diff y la especificación, y no busca estilo.
3. Restringir herramientas a nivel de harness.
4. Paralelizar solo trabajo independiente, con las escrituras en un solo hilo.
5. Encargos con objetivo, formato de salida y límites.
6. Las trampas del proyecto en CLAUDE.md o en skills, alimentadas por los errores observados.

### Cited Findings
- **[DOC] Revisor fresco.** «/code-review reviews the diff in a fresh subagent that hasn't seen your conversation». El ejemplo de encargo termina en «report gaps that affect correctness and skip style», con la advertencia: «A reviewer that's asked to find problems will always find *something*. If you fix every finding, you end up with extra abstraction layers and tests for cases that can't happen.» Alternativa: «A second session is also the easiest independent reviewer you can get.» — [Claude Code best practices](https://code.claude.com/docs/en/best-practices)
- **[VENDOR] Cognition:** el bucle de código y revisión «work[s] best when the coding and review agents do not share any context beforehand». El revisor limpio puede cuestionar la especificación y evita el context rot. Afirman que Devin Review encuentra en promedio 2 bugs por PR y que cerca del 58 % son graves (sin método publicado). — [Cognition, 22 de abril de 2026](https://cognition.com/blog/multi-agents-working)
- **[DOC] Restricción de herramientas como candado:** `tools: Read, Grep, Glob` crea «a reviewer that can't edit anything, and that limit is enforced by Claude Code rather than requested in a prompt». — [Claude Code best practices](https://code.claude.com/docs/en/best-practices). Matiz [ANÉCDOTA]: con Bash, «read-only» no está garantizado; hace falta un hook. — [DEV Community, comentario](https://dev.to/suraj_khaitan_f893c243958/i-built-100-claude-code-subagents-these-are-the-12-that-actually-earn-their-context-3b9b)
- **[DOC] Aislamiento y resumen.** El subagente puede gastar «tens of thousands of tokens or more» explorando y devuelve «a condensed, distilled summary of its work (often 1,000-2,000 tokens)», con «a clear separation of concerns». — [Anthropic, «Effective context engineering for AI agents», 29 de septiembre de 2025](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)
- **[DOC] Cómo encargar.** Cada subagente necesita «an objective, an output format, guidance on the tools and sources to use, and clear task boundaries». Con instrucciones vagas, los subagentes interpretaban mal la tarea y duplicaban búsquedas. — [Anthropic, «How we built our multi-agent research system», 13 de junio de 2025](https://www.anthropic.com/engineering/multi-agent-research-system)
- **[DOC] Dónde no encaja.** Las tareas donde todos los agentes deben compartir contexto o con muchas dependencias encajan mal. «Coding» aparece como ejemplo: tiene menos subtareas realmente paralelizables que la investigación. — [Anthropic, 13 de junio de 2025](https://www.anthropic.com/engineering/multi-agent-research-system)
- **[ANÉCDOTA] Ronacher (30 de julio de 2025):** paralelizar lecturas y escrituras mezcladas da problemas; le funciona para trabajo investigativo. **[VENDOR] Cognition (abril de 2026):** «writes stay single-threaded». — [lucumr](https://lucumr.pocoo.org/2025/7/30/things-that-didnt-work/); [Cognition](https://cognition.com/blog/multi-agents-working)
- **[ANÉCDOTA] Trampas en CLAUDE.md:** el equipo de Cherny añade cada error observado a un CLAUDE.md versionado en git, actualizado «several times a week». — [Threadreader](https://threadreaderapp.com/thread/2007179832300581177.html). **[DOC]** «Describe your architecture and file layout in CLAUDE.md» aparece como consejo viejo: «Claude reads the repo itself. Only write down what isn't in there.» — [Claude Code best practices](https://code.claude.com/docs/en/best-practices)
- **[DOC] Modelo por tarea:** `model: haiku` para trabajos simples (listar importadores, revisar enlaces). Pedir resúmenes cortos «so twenty results don't fill your context anyway». Mirar `/usage` por tipo de subagente «so you can tell which ones are earning their cost». — [Claude Code best practices](https://code.claude.com/docs/en/best-practices)
- **[ANÉCDOTA] Verificación como palanca principal:** Cherny estima que un bucle de verificación «2-3x the quality». — [Threadreader](https://threadreaderapp.com/thread/2007179832300581177.html)
- **[ANÉCDOTA] HN:** theshrike79 usa subagentes para análisis y así «the "main" context only gets the report». redhale los compara con abrir pestañas para buscar una respuesta y cerrarlas después. — [HN vía hn.nuxt.dev](https://hn.nuxt.dev/item/45181577)

### Inferences
- Hay dos formas de «revisor» que suelen confundirse. Un revisor que es un rol con persona no aporta mucho. Un revisor que **no comparte contexto** con quien escribió el código sí aporta, y su valor sale del aislamiento.
- La memoria por agente no aparece en ninguna fuente primaria como práctica efectiva o inefectiva. Lo que se reporta como efectivo es la memoria **en archivos compartidos y revisados** (CLAUDE.md en git).

### Gaps
- No encontré informes de practicantes sobre `memory: project` (memoria por subagente) en Claude Code, ni a favor ni en contra.
- Las skills como alternativa a los roles (el conocimiento del proyecto cargado bajo demanda) no aparecieron con fuente primaria en estas búsquedas.

## 4. Informes medidos o anecdóticos sobre diferencias de calidad y costo

### Takeaway
La única medición directa encontrada sobre personas en código (TechLoom, 1.080 ejecuciones, abril de 2026) da «senior engineer» = sin persona. «Code reviewer» queda +1 punto, quizá por coincidir con la rúbrica, y «mentor» empeora. En costo, los sistemas multiagente gastan unas 15 veces los tokens de un chat según Anthropic. La documentación de Claude Code avisa de que un subagente puede ser más lento y más caro que hacer la tarea en el hilo principal.

### Cited Findings
- **[MEDICIÓN] TechLoom (Johnathen Chilcher), «Does Giving Claude a Persona Actually Help? (1,080 Benchmarks)», 9 de abril de 2026.**
  - Diseño: cuatro condiciones antepuestas al system prompt × Haiku/Sonnet/Opus × bug-fix/generación/refactor × 30 repeticiones. Puntuación compuesta más calidad juzgada por LLM; datos abiertos.
  - Resultados (compuesta, desviación, calidad LLM):
    - Sin persona: 94,1 (σ 8,0); calidad 94,8.
    - senior-engineer: **94,1** (σ 7,7), estadísticamente igual a sin persona; calidad 95,0.
    - code-reviewer: 95,1 (+1,0; σ 6,7); calidad 96,7; +2,0 en Opus.
    - mentor: 93,6; en Opus 89,8 (σ 13,8) frente a 92,6 sin persona.
  - Caveats del autor: solo 4 formulaciones, tareas de un archivo, la redacción de code-reviewer coincide con la rúbrica del evaluador y solo se probó Claude.
  - — [TechLoom](https://techloom.it/blog/persona-sweep-experiment/)
- **[ANÉCDOTA/MEDICIÓN no verificada] MindStudio** reporta una prueba con 162 personas y unos 2.500 prompts: las líneas de persona no superan a pedir la tarea directamente. No revisé su método. — [MindStudio](https://www.mindstudio.ai/blog/claude-code-prompting-mistakes-personas)
- **[VENDOR] Anthropic, 13 de junio de 2025:**
  - El sistema multiagente (Opus 4 líder + Sonnet 4 subagentes) «outperformed single-agent Claude Opus 4 by 90.2%» en su eval interna de investigación.
  - Los agentes usan unas 4 veces los tokens de un chat y los multiagente unas 15 veces.
  - En BrowseComp, el uso de tokens explica el 80 % de la varianza de rendimiento (95 % junto con el número de llamadas a herramientas y la elección de modelo).
  - Es decir: la ganancia viene sobre todo de gastar más tokens en paralelo en tareas de amplitud, no de la especialización por rol.
  - — [Anthropic](https://www.anthropic.com/engineering/multi-agent-research-system)
- **[DOC] Costo de un subagente:** «What they cost you is mostly tokens… Sometimes it's time as well». La caché de prompt de los subagentes dura cinco minutos salvo que se cambie. — [Claude Code best practices](https://code.claude.com/docs/en/best-practices)
- **[ANÉCDOTA] HN, sixhobbits:** con agentes por rol, «the results were pretty bad compared to just using CC with no agent specific instructions». — [HN vía hn.nuxt.dev](https://hn.nuxt.dev/item/45181577)
- **[ANÉCDOTA] Khaitan:** un prompt de persona de 2.000 palabras son unos 2.000 tokens por invocación. test-runner en Haiku devuelve una línea en lugar de unos 5.000 tokens de salida de tests en el hilo principal. — [DEV Community](https://dev.to/suraj_khaitan_f893c243958/i-built-100-claude-code-subagents-these-are-the-12-that-actually-earn-their-context-3b9b)

### Inferences
- Con los modelos actuales, la persona «senior» es ruido neutro en calidad y un costo pequeño pero real en tokens. El rendimiento lo cambian el aislamiento (revisor fresco), la verificación (tests y comprobaciones) y el gasto de tokens en paralelo cuando la tarea es de amplitud.
- La documentación actual de Claude Code ya clasifica «delegar para una respuesta mejor» como consejo obsoleto. Eso choca de frente con metodologías que centran el trabajo en roles de dominio (desarrollador, qa, diseñador) como unidad de calidad. El valor de esos roles se sostiene solo en lo que tengan de frontera, herramientas y trampas del proyecto.

### Gaps
- No hay mediciones independientes de calidad o costo de subagentes por rol frente a por tarea en repositorios reales con varios archivos. TechLoom usa tareas aisladas de un solo archivo.
- No encontré cifras de Anthropic sobre la tasa de error de enrutamiento según el número de subagentes definidos.
