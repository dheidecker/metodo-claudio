# Persona / role prompting ("You are an expert X") and measured LLM performance, 2023-2026

Scope: persona prompting as a single-prompt technique (system prompt or preamble assigning an identity). Multi-agent role division is out of scope. Research date: 2026-12-18.

## 1. What did Zheng et al. measure and conclude?

### Takeaway
Across 162 roles and 2,410 MMLU questions on nine open-weight models, no persona beat the no-persona control. Some personas were slightly worse. A per-question "oracle" best persona would help, but no automatic method picked it much better than chance.

### Cited Findings
- Title: "When 'A Helpful Assistant' Is Not Really Helpful: Personas in System Prompts Do Not Improve Performances of Large Language Models." Authors: Mingqian Zheng, Jiaxin Pei, Lajanugen Logeswaran, Moontae Lee, David Jurgens. v1 posted 16 Nov 2023 (original title "Is 'A Helpful Assistant' the Best Role for Large Language Models?"), v3 posted 9 Oct 2024, accepted to Findings of EMNLP 2024 — [arXiv 2311.10054](https://arxiv.org/abs/2311.10054)
- Design: 162 roles covering 6 types of interpersonal relationship and 8 domains of expertise. The questions were 2,410 MMLU multiple-choice items from 26 subjects, grouped into 8 domains (Law, Medicine, EECS, Math, Politics, Psychology, Natural Science, Economics) — [arXiv 2311.10054](https://arxiv.org/abs/2311.10054); [HTML v3](https://arxiv.org/html/2311.10054v3)
- Models in v3: FLAN-T5-XXL (11B), Llama-3-Instruct 8B and 70B, Mistral-7B-Instruct-v0.2, and Qwen2.5-Instruct from 3B to 72B, nine open-weight models in total. GPT-3.5 and GPT-4 were not tested; the authors give compute cost as the reason and list it as a limitation — [HTML v3](https://arxiv.org/html/2311.10054v3)
- Main result: no persona was significantly better than the no-persona control, and most had no significant effect. Some had small negative effects, and Llama-3-70B showed more negative effects than the smaller models — [HTML v3](https://arxiv.org/html/2311.10054v3)
- Second-order effects, all small:
  - Gender-neutral roles beat gendered roles.
  - In-domain roles beat out-of-domain roles (coefficient 0.004, p<0.01).
  - Audience-framed prompts ("you are talking to a lawyer") beat speaker-framed prompts ("you are a lawyer").
  — [HTML v3](https://arxiv.org/html/2311.10054v3)
- Best-persona selection:
  - Picking the best persona per question (an oracle) raised accuracy significantly.
  - Automatic selection was only marginally better than random, and worse than random for Qwen. The strategies tried were similarity-based, a domain classifier, a role classifier, the best in-domain role and the best overall role.
  - The authors conclude that the effect of personas is "largely random."
  — [HTML v3](https://arxiv.org/html/2311.10054v3); [arXiv abstract](https://arxiv.org/abs/2311.10054)

### Inferences
- The oracle gain is variance, not a usable signal. Per question, a persona changes which questions a model gets right, but nobody can tell in advance which persona helps. This matches the "flips both ways" pattern Kim et al. found (section 2).
- In this study the largest model (Llama-3-70B) was the most hurt by personas. That is weak evidence that more capable models gain less from a persona, or are harmed more.

### Gaps
- I could not confirm which models the 2023 v1 used. The EMNLP version (v3) uses newer open models, so the model list changed between versions.
- The persona-vs-control coefficients appear only in figures and the appendix. The text gives no headline effect size in percentage points.

## 2. What do other studies find?

### Takeaway
2023-2024 results were mixed. Kong et al. found large gains for GPT-3.5 on reasoning, but the effect was inconsistent and could flip per item (Kim et al.). By late 2025 to 2026, the best-controlled studies on newer models (Wharton GAIL, USC PRISM) find no accuracy gain from expert personas on knowledge tasks, and sometimes a loss. Personas can also inject bias.

### Cited Findings
**Positive, GPT-3.5 era**
- Kong et al., "Better Zero-Shot Reasoning with Role-Play Prompting," NAACL 2024 (arXiv Aug 2023).
  - Method: the LLM generates a task-specific role-play prompt in two stages.
  - Results on ChatGPT (gpt-3.5): AQuA rose from 53.5% to 63.8%, and Last Letter from 23.8% to 84.2%. Llama 2 also improved on most datasets.
  - The authors frame role-play as an implicit chain-of-thought trigger.
  — [arXiv 2308.07702](https://arxiv.org/abs/2308.07702v2); [ACL Anthology 2024.naacl-long.228](https://aclanthology.org/2024.naacl-long.228)

**Mixed: "Persona is a double-edged sword"**
- Kim, Yang and Jung (POSTECH and SNU), arXiv 2408.08631 (v2 19 Oct 2024), published in Findings of IJCNLP 2025.
  - Models: GPT-4 (gpt-4-0613), GPT-3.5-turbo-0125 and Llama-3-8B, tested on 12 reasoning datasets (arithmetic, commonsense, symbolic and other).
  - Role-play prompts hurt reasoning on 7 of 12 datasets for Llama-3. An earlier version reported 4 of 12 even for GPT-4.
  - On AQuA, a persona made 15.75% of questions correct and 13.78% incorrect relative to the neutral prompt, so the gains and losses nearly cancel.
  — [arXiv 2408.08631v2](https://arxiv.org/html/2408.08631v2); [ACL Anthology 2025.findings-ijcnlp.51](https://aclanthology.org/2025.findings-ijcnlp.51)
- Their fix, "Jekyll & Hyde," runs both a persona prompt and a neutral prompt and lets an LLM evaluator pick the better answer.
  - GPT-4 averages, base / persona / J&H: arithmetic 91.06 / 92.28 / 93.15; commonsense-symbolic-other 61.37 / 77.08 / 79.24.
  - Cost: about 3.8 to 5 LLM calls per instance.
  — [arXiv 2408.08631v2](https://arxiv.org/html/2408.08631v2)
- LLM-generated personas gave more stable results than handcrafted ones. A January 2026 follow-up ("Persona Switch") still describes persona gains as "inconsistent across different tasks or instances" — [arXiv 2408.08631](https://arxiv.org/abs/2408.08631); [arXiv 2601.15708](https://arxiv.org/html/2601.15708v1)

**Wharton Generative AI Labs, Prompting Science Report 4 (Dec 2025)**
- "Playing Pretend: Expert Personas Don't Improve Factual Accuracy." Authors: Savir Basil, Ina Shapiro, Dan Shapiro, Ethan Mollick, Lilach Mollick, Lennart Meincke. Posted to arXiv 5 Dec 2025; GAIL page dated 7 Dec 2025 — [arXiv 2512.05858](https://arxiv.org/abs/2512.05858); [GAIL report](https://gail.wharton.upenn.edu/research-and-insights/playing-pretend-expert-personas/); [SSRN](https://papers.ssrn.com/abstract=5879722)
- Models: GPT-4o (2024-08-06), GPT-4o-mini (2024-07-18), o3-mini, o4-mini (2025-04-16), Gemini 2.0 Flash and Gemini 2.5 Flash. No Claude model was tested — [GAIL report](https://gail.wharton.upenn.edu/research-and-insights/playing-pretend-expert-personas/)
- Method: zero-shot, temperature 1.0, 25 trials per question per condition. GPQA Diamond: 198 questions, 4,950 runs per prompt per model. MMLU-Pro: 300 questions in engineering, law and chemistry, 7,500 runs per prompt per model. Conditions: in-domain, adjacent and unrelated experts; low-knowledge personas (layperson, young child, toddler); and a no-persona baseline — [GAIL report](https://gail.wharton.upenn.edu/research-and-insights/playing-pretend-expert-personas/)
- GPQA results:
  - No expert persona reliably beat the baseline on any model, including domain-matched experts.
  - The only significant gain was the "Young Child" persona on Gemini 2.5 Flash (RD=0.098, p=0.005), which the authors treat as a quirk.
  — [GAIL report](https://gail.wharton.upenn.edu/research-and-insights/playing-pretend-expert-personas/)
- MMLU-Pro results:
  - For 5 of 6 models, no expert persona beat the baseline, and there were 9 significant negative differences.
  - Exception: Gemini 2.0 Flash gained modestly from expert personas (Engineering Expert RD=0.089, p=0.002). Gemini 2.5 Flash did not, so the authors call it model-specific.
  — [GAIL report](https://gail.wharton.upenn.edu/research-and-insights/playing-pretend-expert-personas/)
- Low-knowledge personas consistently lowered accuracy, and the harm grew with the degree of implied ignorance. For example, all three low-knowledge personas hurt o4-mini on GPQA, and Toddler hurt GPT-4o — [GAIL report](https://gail.wharton.upenn.edu/research-and-insights/playing-pretend-expert-personas/)
- Backfire: with out-of-domain expert personas, Gemini 2.5 Flash refused an average of 10.56 of 25 trials per question, saying it lacked the expertise — [GAIL report](https://gail.wharton.upenn.edu/research-and-insights/playing-pretend-expert-personas/)
- Recommendation: put effort into task-specific instructions, examples and evaluation rather than personas. Personas may still be useful for tone or perspective. The report cites Google Vertex AI's guide, which recommends "assign a role" — [GAIL report](https://gail.wharton.upenn.edu/research-and-insights/playing-pretend-expert-personas/); [Wharton Knowledge coverage](https://knowledge.wharton.upenn.edu/article/why-you-shouldnt-ask-chatbots-to-act-like-an-expert/)
- Critique: Mullens and Shen, "The Arrival of AGI? When Expert Personas Exceed Expert Benchmarks" (arXiv 2603.20225, 4 Mar 2026).
  - They argue the Wharton null result comes from its design: baseline near ceiling, persona placed below the system prompt hierarchy, format constraints that suppress reasoning, and excluded providers.
  - On the hardest GPQA items, they claim expert personas eliminate baseline errors on items whose answer keys are valid, and that about half of those hardest items have indefensible keys.
  - The abstract gives no numbers and names no models. This is an unreviewed preprint with a provocative framing; treat it with caution.
  — [arXiv 2603.20225](https://arxiv.org/abs/2603.20225)

**USC PRISM (Mar 2026)**
- Hu, Rostami and Thomason, "Expert Personas Improve LLM Alignment but Damage Accuracy: Bootstrapping Intent-Based Persona Routing with PRISM," arXiv 2603.18507, 19 Mar 2026 — [arXiv 2603.18507](https://arxiv.org/abs/2603.18507)
- Models: Qwen2.5-7B-Instruct, Llama-3.1-8B-Instruct, Mistral-7B-Instruct-v0.3, Mixtral-8x7B (analysis only), R1-Distill-Qwen-7B and R1-Distill-Llama-8B. All are small open models; no frontier model was tested — [HTML](https://arxiv.org/html/2603.18507)
- MMLU: every persona variant lowered accuracy. Qwen2.5-7B went from 71.6% to 68.0% with the minimum persona and 66.3% with the long persona. Table 1 shows 71.7% to 69.0%, so the paper's own numbers are inconsistent. For R1-Distill-Qwen-7B, MMLU fell from 52.6% to 34.4% with an expert persona — [HTML](https://arxiv.org/html/2603.18507); [Search Engine Journal coverage](https://searchenginejournal.com/research-you-are-an-expert-prompts-can-damage-factual-accuracy/570397/)
- MT-Bench average with an expert persona: about flat for Qwen (7.56 to 7.53), but Mistral-7B fell sharply (8.74 to 7.16), with drops in every category — [HTML](https://arxiv.org/html/2603.18507)
- For reasoning-distilled models, the authors say any gain from personas comes mainly from added context length, and that an expert persona can hurt more than a random one — [HTML](https://arxiv.org/html/2603.18507)

**Bias induced by personas**
- Gupta et al. (AI2), "Bias Runs Deep: Implicit Reasoning Biases in Persona-Assigned LLMs," ICLR 2024 (arXiv Nov 2023).
  - Setup: 24 reasoning datasets, 19 socio-demographic personas; models were two ChatGPT-3.5 versions, GPT-4-Turbo and Llama-2-70b-chat.
  - Bias appeared under every persona for ChatGPT-3.5 and under 42% of personas for GPT-4-Turbo.
  - A "physically disabled" persona scored 33% lower on average than an "able-bodied" one.
  - Simple prompt-based mitigations were not enough.
  — [arXiv 2311.04892](https://arxiv.org/abs/2311.04892); [ICLR 2024](https://iclr.cc/virtual/2024/poster/17986)

### Inferences
- The most cited positive result (Kong et al.) is from GPT-3.5 without chain-of-thought. Its own framing, role-play as an implicit CoT trigger, suggests the benefit overlaps with what reasoning models now do by default. This is my inference; no paper tests it directly on frontier reasoning models.
- Across studies the sign of the effect is consistent:
  - Expert persona on knowledge or factual QA: about zero to negative.
  - Low-knowledge or irrelevant persona: negative.
  - Demographic persona: introduces bias.

### Gaps
- Wharton's per-model percentage-point deltas for most conditions are only in charts; I could not extract them.
- I found no peer-reviewed replication of the Mullens and Shen critique.

## 3. Does persona prompting help on dimensions other than accuracy?

### Takeaway
Yes, with moderate evidence. Personas reliably shift style, tone, verbosity, safety refusal and adherence to stylistic or intent criteria. That is where vendors still recommend them. These shifts are behavioral-policy changes, not added competence, and they can backfire, for example as refusals or in-character disclaimers.

### Cited Findings
- PRISM: personas "consistently enhance" adherence to stylistic, intent and safety criteria while damaging factual accuracy. On Qwen2.5-7B, JailbreakBench refusal went from 55.7% to 69.6% with expert prompting; the paper's text cites 53.2% to 70.9% for a "Safety Monitor" persona. Their remedy, PRISM, is a LoRA gate that applies the persona only for generative or alignment tasks and rarely for MMLU-type tasks — [arXiv 2603.18507 HTML](https://arxiv.org/html/2603.18507); [Search Engine Journal](https://searchenginejournal.com/research-you-are-an-expert-prompts-can-damage-factual-accuracy/570397/)
- Wharton GAIL: personas may still be useful for "tone," perspective and guiding user thinking, though not for factual accuracy — [GAIL report](https://gail.wharton.upenn.edu/research-and-insights/playing-pretend-expert-personas/)
- Verbosity, measured on frontier models in 2026 (Salomon et al.):
  - A "minimalist engineer" persona on Claude Opus cut visible output by 30% (33% of output tokens) with no gain in correctness.
  - A "thorough engineer" persona increased output with no gain in correctness.
  — [arXiv 2607.17420](https://arxiv.org/abs/2607.17420)
- Refusal as a side effect: out-of-domain expert personas made Gemini 2.5 Flash refuse about 42% of trials (10.56 of 25) — [GAIL report](https://gail.wharton.upenn.edu/research-and-insights/playing-pretend-expert-personas/)
- Vendor guidance as of Dec 2026: Anthropic's "Prompting best practices" page, which covers Claude Opus 4.6 through 5.5, Sonnet 5.x, Fable and Mythos 5.x, still has a "Give Claude a role" section. It says "Setting a role in the system prompt focuses Claude's behavior and tone for your use case. Even a single sentence makes a difference." The example is "You are a helpful coding assistant specializing in Python." The same page stresses giving context and the motivation behind instructions, and treating Claude like "a brilliant but new employee who lacks context on your norms and workflows" — [Anthropic docs](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)

### Inferences
- The vendor's claim is about behavior and tone, not accuracy, which is consistent with the academic evidence. A one-line role is cheap framing. The work that changes outcomes is context: norms, constraints, why things matter.

### Gaps
- I found no controlled study isolating whether a role line improves adherence to project conventions (naming, frameworks) compared with stating those conventions directly.

## 4. Evidence on coding / software engineering and agentic tasks

### Takeaway
On frontier coding models (Claude Opus 4.x, GPT-5.5, Gemini 2.5 Pro), engineer personas did not improve correctness. Mismatched or demographic personas can lower it, depending on the model. In agents, task-irrelevant personas caused degradation of up to 26.2%. One large SWE-bench study found that what helps is negative constraints ("do not..."), not identity statements.

### Cited Findings
- Salomon, Israel, Safruti and Shaked (Bluebear Security), "The Librarian Who Refused to Code: Model-Dependent Identity Enactment in LLM Code Generation," arXiv 2607.17420, 19 Jul 2026, pre-registered.
  - Models: claude-opus-4-8 and GPT-5.5. Tasks: 12 code tasks, 480 completions; conditions were no persona, minimalist engineer, thorough engineer and research librarian.
  - Neither engineer persona improved correctness.
  - On Claude Opus, the librarian persona cut mean correctness from 0.92 to 0.67. It produced in-character disclaimers in 55 of 60 responses and 12 no-code answers.
  - GPT-5.5 showed none of these behaviors.
  - The authors conclude that personas act as "model-dependent behavioral-policy biases rather than universal quality interventions."
  - Caveat: correctness was scored with derived scores, not the full test harness, and the refusal finding is exploratory.
  — [arXiv 2607.17420](https://arxiv.org/abs/2607.17420)
- PRISM on MT-Bench coding: an expert persona lowered the score for Qwen2.5-7B (7.40 to 6.75) and Mistral-7B (9.00 to 7.35). For R1-distilled models, any persona raised coding scores, which the authors attribute to added context length — [arXiv 2603.18507 HTML](https://arxiv.org/html/2603.18507)
- Guo et al., ACL 2025, "Personality-Guided Code Generation": a programmer personality matched to each task and generated by GPT-4o improved pass rates in 23 of 28 LLM-dataset combinations, with up to 13.8% when combined with CoT. Note that this persona is task-specific and generated per task, not a generic "senior developer" line — [arXiv 2411.00006](https://arxiv.org/html/2411.00006v2); [ACL 2025](https://aclanthology.org/2025.acl-long.54)
- CodePromptEval (arXiv 2412.20545) tested a persona among other techniques for function-level code generation. It found a correctness-versus-quality trade-off and mixed persona effects that varied by model — [arXiv 2412.20545](https://arxiv.org/abs/2412.20545v2)
- User-persona bias in code (Gupta, Beschastnikh, de Souza, Rodríguez-Pérez et al., arXiv 2609.22102, 12 Aug 2026, under review at EMSE).
  - Setup: 18 demographic user personas, more than 35,000 programs, scored on LiveCodeBench, run on Gemini 2.5 Pro and GPT-OSS-120B.
  - Gemini 2.5 Pro lost 1.54 pp of correctness on average with personas. GPT-OSS-120B gained 3.4 to 5.7%, so the direction is model-dependent.
  - Demographic markers leaked into up to 65% of responses and 70% of reasoning traces.
  — [arXiv 2609.22102](https://arxiv.org/abs/2609.22102)
- Agents: Cao, Sun and Yue, "From Biased Chatbots to Biased Agents: Examining Role Assignment Effects on LLM Agent Robustness," arXiv 2602.12285, 21 Jan 2026, AAAI 2026 TrustAgent workshop.
  - Demographic personas unrelated to the task were assigned to agents on five benchmarks covering strategic reasoning, planning and technical operations.
  - Persona cues alone caused degradation of up to 26.2%.
  - Per a search-result summary, OS-interaction and database tasks stayed relatively stable, while multi-step reasoning and planning were more vulnerable. The abstract page does not name the models.
  — [arXiv 2602.12285](https://arxiv.org/abs/2602.12285); [HTML](https://arxiv.org/html/2602.12285v1)
- Related agent-configuration evidence, about rules rather than personas: Zhang et al., "Guardrails Beat Guidance," arXiv 2604.11088 (Apr 2026, v2 May 2026).
  - Setup: more than 5,000 runs of Claude Code with Opus 4.6 on a discriminative subset of SWE-bench Verified, using 679 community rule files that included persona definitions.
  - Random rules improved performance as much as expert-curated ones (+13.8 pp each), which suggests a content-independent context-priming effect.
  - Every individually beneficial rule was a negative constraint ("do not refactor unrelated code"), and every individually harmful rule was a positive directive ("follow code style").
  - Recommendation: "constrain what agents must not do, rather than prescribing what they should."
  - The study did not report persona-specific conditions.
  — [arXiv 2604.11088](https://arxiv.org/abs/2604.11088)

### Inferences
- For coding agents, the useful content of a "desarrollador" role is its boundaries and prohibitions plus project context, not the identity statement. A generic "you are a senior developer" line showed no correctness benefit on frontier models (Salomon et al.).
- Model dependence (Claude Opus enacts identity more literally than GPT-5.5 in Salomon et al.) means a persona that drifts away from the task's domain is riskier on Claude.

### Gaps
- I found no study that ablates only a persona line on SWE-bench or another standard agentic coding benchmark.
- Cao et al.'s models and per-benchmark numbers were not visible in the abstract.

## 5. Do the newest models show smaller or no effect compared with older ones?

### Takeaway
Broadly yes for accuracy. The large positive effects came from GPT-3.5 without chain-of-thought (2023). Studies of 2024-2026 models (GPT-4o, o3-mini, o4-mini, Gemini 2.5, Claude Opus 4.x, GPT-5.5) show no reliable gain from expert personas, while harmful personas still hurt. The effect on behavior (tone, verbosity, refusals, literal enactment of an identity) persists and is model-specific. No study directly measures a time trend across model generations.

### Cited Findings
- 2023, GPT-3.5: large gains from role-play prompting, for example AQuA 53.5% to 63.8% — [Kong et al.](https://arxiv.org/abs/2308.07702v2)
- 2024, GPT-4 and Llama-3: inconsistent, with degradation on 4 of 12 datasets (GPT-4) and 7 of 12 (Llama-3) — [Kim et al.](https://arxiv.org/html/2408.08631v2)
- 2024, open models up to 70B: no persona beat the control, and the larger Llama-3-70B was hurt more — [Zheng et al.](https://arxiv.org/html/2311.10054v3)
- 2025, GPT-4o, o3-mini, o4-mini and Gemini 2.0/2.5 Flash: no consistent gain from expert personas. The one positive exception (Gemini 2.0 Flash) disappeared in Gemini 2.5 Flash — [Wharton GAIL](https://gail.wharton.upenn.edu/research-and-insights/playing-pretend-expert-personas/)
- 2026, claude-opus-4-8 and GPT-5.5: engineer personas changed verbosity but not correctness; a mismatched persona hurt Claude only — [Salomon et al.](https://arxiv.org/abs/2607.17420)
- 2026, reasoning-distilled small models: an expert persona caused large MMLU drops (R1-Distill-Qwen-7B 52.6% to 34.4%) — [PRISM](https://arxiv.org/html/2603.18507)
- Counterpoint: Mullens and Shen argue that newer-model null results partly reflect broken benchmarks near ceiling, not a lack of persona effect — [arXiv 2603.20225](https://arxiv.org/abs/2603.20225)
- Vendor guidance has not removed role prompting. Anthropic's current docs, covering Claude 4.6 to 5.5, still recommend a role, framed as focusing "behavior and tone" — [Anthropic docs](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)

### Inferences
- Likely mechanism (inference): the 2023 gains came from role-play acting as an implicit reasoning trigger. Instruction-tuned and reasoning models already reason by default, so that headroom is gone, while the persona's side effects remain: tone, refusals, bias, and literal identity enactment.
- Practical reading for agent design: a role name and a one-line identity are harmless-to-mildly-useful framing for tone. The measurable value is in task context, explicit constraints (especially "do not" rules), and the right tools and scope. Personas that mismatch the task, or carry demographic or "low-knowledge" cues, carry measurable risk.

### Gaps
- No study tested Claude 4.5/5.x, GPT-5 or Gemini 3 on persona-vs-no-persona accuracy with a large standard benchmark. The newest frontier evidence (Salomon et al.) is small: 12 tasks and 2 models.
- No longitudinal study holds the protocol fixed across model generations, so "smaller effect in newer models" is pieced together from different studies with different designs.
