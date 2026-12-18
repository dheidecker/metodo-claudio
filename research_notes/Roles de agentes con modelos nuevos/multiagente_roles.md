# Role-based multi-agent LLM systems vs single-agent / task-decomposed approaches (2023-2026)

Research date: 2026-12-18. All sources fetched or searched on that date. Where only an abstract or search snippet was available, this is noted.

## Q1. What did MetaGPT and ChatDev (2023) claim, and how have later evaluations judged role-based SOP pipelines?

### Takeaway
MetaGPT and ChatDev (2023) claimed that assigning job roles (PM, architect, engineer, QA) along an SOP "assembly line" beat single-model code generation. Those claims came from the authors' own benchmarks (HumanEval/MBPP, SoftwareDev, executability). Independent 2025 evaluations found role-based frameworks failing on 41-86.7% of tasks and giving minimal gains over single agents. No head-to-head SWE-bench result for MetaGPT or ChatDev was found. SWE-bench issue resolution has been driven mostly by single-agent scaffolds.

### Cited Findings
- MetaGPT (arXiv 2308.00352, v1 1 Aug 2023, latest v7 1 Nov 2024; Hong et al., including Schmidhuber) "encodes Standardized Operating Procedures (SOPs) into prompt sequences" and "utilizes an assembly line paradigm to assign diverse roles to various agents". It was motivated by "logic inconsistencies due to cascading hallucinations" when LLMs are naively chained — [arXiv abstract](https://arxiv.org/abs/2308.00352)
- MetaGPT's roles are Product Manager, Architect, Project Manager, Engineer and QA Engineer. It reports 85.9% and 87.7% Pass@1 (HumanEval and MBPP; the text lists them in that order). Executable feedback adds 4.2% and 5.4% — [MetaGPT v7 HTML](https://arxiv.org/html/2308.00352v7)
- On its self-built SoftwareDev benchmark, MetaGPT vs ChatDev scored: executability 3.75 vs 2.25 (out of 4), tokens 31,255 vs 19,292, code lines 251.4 vs 77.5, human revision cost 0.83 vs 2.5, running time 541s vs 762s — [MetaGPT v7 HTML, Table 1](https://arxiv.org/html/2308.00352v7)
- ChatDev's ACL 2024 paper reportedly claims 88% executability (vs 41% MetaGPT, 36% GPT-Engineer) and 56% completeness (vs 48% / 50%), again on the authors' own evaluation, not SWE-bench. This is a secondary summary; the primary paper was not fetched — [aiwg REF-012 summary of ChatDev](https://cdn.jsdelivr.net/npm/aiwg@2026.8.8/docs/references/REF-012-chatdev-multi-agent-software.md)
- The same secondary summary says ChatDev's ablation found that removing role assignments from system prompts caused the largest performance drop. Within the ChatDev pipeline and with 2023 models, roles mattered — [aiwg REF-012 summary](https://cdn.jsdelivr.net/npm/aiwg@2026.8.8/docs/references/REF-012-chatdev-multi-agent-software.md)
- The MAST study (Cemri et al., 2025) included MetaGPT and ChatDev among 7 open-source MAS. It reported a "41% to 86.7% failure rate on 7 state-of-the-art (SOTA) open-source MAS". It also says MAS "performance gains often remain minimal compared to single-agent frameworks" — [arXiv 2503.13657v3](https://arxiv.org/html/2503.13657v3)
- Counter-evidence: SWE-Dev (arXiv 2505.16975, May 2025) found "MASs generally outperform single-agent baselines in modest margins" on feature-driven development. This comes from a search snippet; the full paper was not read — [arXiv 2505.16975](https://arxiv.org/pdf/2505.16975v2)
- E2EDevBench (Zeng et al., 6 Nov 2025) found that state-of-the-art agents fulfill "approximately 50% of requirements". It also found that success is "critically dependent on the architectural strategy for task decomposition and collaboration". It names "the omission of requirements and inadequate self-verification" as the main bottleneck. The abstract gives no per-architecture numbers — [arXiv 2511.04064](https://arxiv.org/abs/2511.04064)
- Yin et al. (2 Nov 2025) evaluated 7 general-purpose agent frameworks on development, vulnerability detection and repair. They found "moderate overall performance". The multi-agent AgentOrchestra "exhibit[s] the longest trajectories and the most correction attempts due to coordination overhead" — [arXiv 2511.00872](https://arxiv.org/abs/2511.00872)
- CODER (arXiv 2406.01304, 2024) notes that on SWE-bench issue resolution, "the agent-based approaches primarily focus on a single agent" (search snippet) — [arXiv 2406.01304](https://arxiv.org/pdf/2406.01304)
- Kapoor et al., "AI Agents That Matter" (1 Jul 2024): "SOTA agents are needlessly complex and costly" and "the community has reached mistaken conclusions about the sources of accuracy gains". They urge joint cost-accuracy optimization — [arXiv 2407.01502](https://arxiv.org/abs/2407.01502)

### Inferences
- The 2023 role-pipeline wins were measured against weak 2023 baselines (single GPT-3.5/GPT-4 calls without tools or iteration), on self-made benchmarks. Later independent work evaluates against agentic single-agent baselines, and there the advantage shrinks or disappears.
- ChatDev's role ablation shows roles mattered *inside that pipeline*. It does not show that a role pipeline beats a capable single agent with tools.
- MetaGPT used about 1.6x ChatDev's tokens. Pipeline benefits are rarely reported cost-normalized, which is the critique of Kapoor et al. and of Tran and Kiela (Q3).

### Gaps
- No SWE-bench Verified score for MetaGPT or ChatDev was found. No independent replication of their HumanEval numbers was fetched.
- The ChatDev primary paper (arXiv 2307.07924) was not fetched. Its numbers above come from a secondary summary.
- Kapoor et al.'s specific HumanEval baseline numbers (simple retry/warming baselines vs complex agents) were not confirmed; only the abstract was read.

## Q2. What does "Why Do Multi-Agent LLM Systems Fail?" (Cemri et al., 2025, MAST) find?

### Takeaway
Across 7 open-source multi-agent frameworks, including MetaGPT and ChatDev, MAS failed on 41% to 86.7% of tasks. Failures split roughly 44% system design/specification, 32% inter-agent misalignment and 24% task verification. "Disobey role specification" itself is rare (1.5%). Most failures come from task-spec violations, step repetition, missing termination awareness, reasoning-action mismatch and weak verification. Targeted fixes to roles and verification help (+9.4% and +15.6%) but do not close the gap.

### Cited Findings
- The paper is arXiv 2503.13657 by Cemri, Pan, Yang, Agrawal, Chopra, Tiwari, Keutzer, Parameswaran, Klein, Ramchandran, Zaharia, Gonzalez and Stoica (UC Berkeley et al.). Versions: v1 17 Mar 2025, v2 22 Apr 2025, v3 26 Oct 2025 — [arXiv abstract](https://arxiv.org/abs/2503.13657)
- The dataset, MAST-Data, has 1,600+ annotated traces from 7 frameworks. The taxonomy was built from 150 traces with expert annotators (kappa = 0.88) and has 14 failure modes in 3 categories. Models: GPT-4, Claude 3, Qwen2.5, CodeLlama. Tasks: coding, math, general agentic. The abstract says MAS gains on benchmarks are "often minimal" — [arXiv abstract](https://arxiv.org/abs/2503.13657)
- Frameworks: MetaGPT, ChatDev, HyperAgent, AppWorld, AG2 (MathChat), Magentic-One, OpenManus — [arXiv 2503.13657v3](https://arxiv.org/html/2503.13657v3)
- Failure rate is 41%-86.7% across these SOTA open-source MAS — [arXiv 2503.13657v3](https://arxiv.org/html/2503.13657v3)
- Failure-mode shares (category sums computed from the mode figures; the paper's Figure 1 has the official totals) — [arXiv 2503.13657v3](https://arxiv.org/html/2503.13657v3):
  - FC1 System design / specification (~44%): disobey task spec 11.8%, **disobey role spec 1.5%**, step repetition 15.7%, loss of conversation history 2.8%, unaware of termination conditions 12.4%
  - FC2 Inter-agent misalignment (~32%): conversation reset 2.2%, fail to ask for clarification 6.8%, task derailment 7.4%, information withholding 0.85%, ignored other agent's input 1.9%, reasoning-action mismatch 13.2%
  - FC3 Task verification (~24%): premature termination 6.2%, no/incomplete verification 8.2%, incorrect verification 9.1%
- Framework patterns: AppWorld often terminates prematurely, OpenManus repeats steps, HyperAgent shows step repetition and incorrect verification — [arXiv 2503.13657v3](https://arxiv.org/html/2503.13657v3)
- Interventions on ChatDev: making the CEO role have the final say (a role-spec fix) gave "+9.4% increase in overall task success rate". Adding a high-level task-objective verification step gave "+15.6% improvement in task success" on ProgramDev — [arXiv 2503.13657v3](https://arxiv.org/html/2503.13657v3)

### Inferences
- The dominant failures (unclear task spec, repetition, termination, no verification) are failures of specification and verification, not of missing expertise. Adding more role personas does not address them. Explicit task specs, stop conditions and an independent verifier do.
- Verification was the largest single lever tested (+15.6%), ahead of the role-hierarchy fix (+9.4%). This is consistent with the later industry shift toward generator-verifier loops (Q4).

### Gaps
- Per-framework success rates and the AG2/MathChat intervention numbers were not extracted (the paper text was truncated at 100k characters).
- MAST traces used 2023-2024 models (GPT-4, Claude 3). No follow-up applying MAST to 2025-2026 frontier models was found.

## Q3. Multi-agent vs a single strong agent: does the multi-agent advantage shrink as base models improve?

### Takeaway
Yes, and this is now the main empirical finding. Since 2024, several studies find that a well-prompted or well-budgeted single agent matches multi-agent discussion or teams. The MAS advantage shrinks as models improve. Controlled scaling studies by Google and collaborators (Dec 2025 to 2026, including Nature Machine Intelligence) show multi-agent setups help on parallelizable/decomposable tasks (+81%) but degrade sequential tasks by 39-70%. The single-agent baseline's capability is the best predictor of whether adding agents helps, with diminishing or negative returns above roughly 45% baseline accuracy. Under equal thinking-token budgets, single agents match or beat MAS.

### Cited Findings
- Wang et al., "Rethinking the Bounds of LLM Reasoning: Are Multi-Agent Discussions the Key?" (arXiv 2402.18272, Feb 2024; ACL 2024): "a single-agent LLM with strong prompts can achieve almost the same performance as the best existing discussion approach on a wide range of reasoning tasks and backbone LLMs". Multi-agent discussion beats a single agent "only when there is no demonstration in the prompt". Common discussion errors are judge mistakes and wrong-answer propagation — [ACL Anthology 2024.acl-long.331](https://aclanthology.org/2024.acl-long.331); [arXiv](https://arxiv.org/abs/2402.18272v1)
- Gao et al. (UIUC), "Single-agent or Multi-agent Systems? Why Not Both?" (arXiv 2505.18286, 23 May 2025): MAS benefits over single-agent systems "diminish as LLM capabilities improve". Frontier models "have rapidly advanced in long-context reasoning, memory retention, and tool usage, mitigating many limitations that originally motivated MAS designs". Their hybrid cascades requests between SAS and MAS, improving accuracy 1.1-12% and cutting cost up to 20%. This is from the abstract via search — [arXiv 2505.18286](https://arxiv.org/abs/2505.18286v1)
- Kim et al., "Towards a Science of Scaling Agent Systems" (arXiv 2512.08296, Dec 2025, v3 8 Apr 2026; Google Research/DeepMind/MIT et al.). It covers 180 configurations on 4 benchmarks (Finance-Agent, BrowseComp-Plus, PlanCraft, Workbench), 5 architectures (single, independent, centralized, decentralized, hybrid) and GPT, Gemini and Claude models — [Google Research blog, 28 Jan 2026](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/); [arXiv](https://arxiv.org/abs/2512.08296)
  - Centralized coordination gave +80.9% on parallelizable financial reasoning. On sequential planning (PlanCraft), "every multi-agent variant" degraded performance by 39-70%, attributed to coordination overhead consuming "cognitive budget" — [Google Research blog](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/)
  - Independent (non-communicating) agents amplified errors up to 17.2x. Centralized orchestrator systems contained this to 4.4x, with the orchestrator acting as a "validation bottleneck" — [Google Research blog](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/)
  - Tool-coordination trade-off: overhead grows disproportionately as tool count rises, with coding agents with 16+ tools given as the example — [Google Research blog](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/)
  - Coordination yields diminishing or negative returns once single-agent baselines exceed about 45% (search snippet of the arXiv abstract). The predictive model picks the best strategy for 87% of held-out configurations — [arXiv 2512.08296](https://arxiv.org/abs/2512.08296); [MIT Media Lab project page](https://www.media.mit.edu/projects/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/overview/)
- Kim et al., "Capable language models can outgrow the benefits of collaboration" (2026, apparently Nature Machine Intelligence per the hosting page). It covers 260 configurations, 6 benchmarks, 5 architectures and 3 LLM families. "single-agent baseline performance emerges as the most robust predictor" of whether coordination helps. A capability-saturation threshold, "beyond which additional agents are unlikely to improve performance", predicted the effect in 94% of validation configurations **on SWE-bench Verified and Terminal-Bench**. The authors frame it as "a practical selection rule rather than a universal scaling principle" — [UW Ubicomp Lab publication page](https://ubicomplab.cs.washington.edu/publications/Zhihan_NatureMI2026/)
- Tran and Kiela, "Single-Agent LLMs Outperform Multi-Agent Systems on Multi-Hop Reasoning Under Equal Thinking Token Budgets" (arXiv 2604.02460, 2 Apr 2026, v2 11 Apr 2026): "SAS consistently match or outperform MAS on multi-hop reasoning tasks when reasoning tokens are held constant". "many reported advantages of multi-agent systems are better explained by unaccounted computation and context effects". MAS becomes competitive when a single agent's context utilization is degraded or more compute is spent. They also flag budget-control artifacts in APIs (notably Gemini 2.5) — [arXiv 2604.02460](https://arxiv.org/abs/2604.02460)
- Anthropic (13 Jun 2025): on BrowseComp, "token usage alone explains 80% of the variance". Token usage, tool-call count and model choice together explain 95% — [Anthropic engineering](https://www.anthropic.com/engineering/multi-agent-research-system)

### Inferences
- The evidence converges on three points. (a) Much of the MAS gain is extra compute. (b) MAS helps when work is parallelizable or overflows one context window. (c) Sequential, tightly coupled work, such as most coding, gets worse when split across agents.
- The strongest result for coding is the SWE-bench Verified / Terminal-Bench threshold in the Nature MI paper. With frontier models already well above about 45% on those benchmarks, adding coordinating agents is predicted not to help.
- A "developer, QA, designer" pipeline is a sequential hand-off chain, which is the topology these studies find degrades performance (−39-70% on sequential tasks).

### Gaps
- Exact per-benchmark numbers for the Nature MI paper and Tran and Kiela were not extracted (abstract-level only).
- The ~45% threshold was not confirmed on the Google blog page itself; it comes from the arXiv abstract via search snippet.
- No study isolates "role persona labels" from "task decomposition" as separate variables in multi-agent coding with 2025-2026 frontier models.

## Q4. Industry positions (Cognition, Anthropic, LangChain) and 2025-2026 follow-ups

### Takeaway
In June 2025, Cognition ("Don't Build Multi-Agents") and Anthropic (multi-agent research system) agreed on the boundary. Multi-agent works for breadth-first, read-heavy, parallelizable work at about 15x chat token cost. It fits coding poorly because of shared context and implicit decisions. LangChain concurred ("read is easier than write"). Cognition's April 2026 follow-up says a narrower class works: single-threaded writes with advisory agents (clean-context reviewers, a "smart friend" stronger model, manager/child map-reduce). It explicitly calls persona prompting gimmicky.

### Cited Findings
- Cognition, Walden Yan, "Don't Build Multi-Agents" (12 Jun 2025). Its two principles are "Share context, and share full agent traces, not just individual messages" and "Actions carry implicit decisions, and conflicting decisions carry bad results". In the Flappy Bird example, subagents splitting background and bird produce inconsistent pieces. Its recommendation is a single-threaded linear agent, with history compression for long tasks. Claude Code subagents mainly answer well-defined questions, don't write code, and keep investigative work out of the main history — [Cognition blog](https://cognition.com/blog/dont-build-multi-agents)
- Anthropic, "How we built our multi-agent research system" (13 Jun 2025). A lead Opus 4 with Sonnet 4 subagents beat single-agent Opus 4 by 90.2% on an internal research eval. Agents use about 4x the tokens of chat, and multi-agent systems about 15x — [Anthropic engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- Anthropic, same post, on fit: it works for "breadth-first", heavily parallelizable tasks, information exceeding one context window, and many complex tools. It fits poorly where agents need shared context or have many dependencies: "most coding tasks involve fewer truly parallelizable tasks than research" — [Anthropic engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- Anthropic, same post, on delegation quality: vague instructions led subagents to duplicate work (e.g., two subagents both researched 2025 supply chains). "Each subagent needs an objective, an output format, guidance on the tools and sources to use, and clear task boundaries." Effort-scaling rules ranged from 1 agent with 3-10 tool calls for simple fact-finding to 10+ subagents for complex research — [Anthropic engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- LangChain, Harrison Chase, "How and when to build multi-agent systems" (June 2025): "context engineering is crucial", and "multi-agent systems that primarily 'read' are easier than those that 'write'". It endorses the same fit/poor-fit boundary as Anthropic (search snippet) — [LangChain blog](https://blog.langchain.com/how-and-when-to-build-multi-agent-systems)
- Cognition, Walden Yan, "Multi-Agents: What's Actually Working" (22 Apr 2026). Multi-agent systems "work best today when writes stay single-threaded and the additional agents contribute intelligence rather than actions". Parallel-writer swarms still see little adoption, and unstructured agent networks are "mostly a distraction" — [Cognition blog](https://cognition.com/blog/multi-agents-working)
- Cognition 2026, on review loops: Devin Review catches about 2 bugs per PR on average, about 58% severe. The reviewer works best with a clean context (sees only the diff, avoids context rot). Agents "don't have egos", so shared bias comes from training, not persona. Coding agents filter review feedback against user instructions to avoid loops and out-of-scope work — [Cognition blog](https://cognition.com/blog/multi-agents-working)
- Cognition 2026, on the "Smart Friend" pattern: a primary model escalates to a stronger model with a fork of the full context. Cross-frontier routing (Claude/GPT) gave "real gains in the trickiest scenarios". It failed when the weak primary (SWE-1.5) was too far below Sonnet 4.5 to judge when to escalate — [Cognition blog](https://cognition.com/blog/multi-agents-working)
- Cognition 2026, on manager/child Devins ("map-reduce-and-manage"): this is live in Devin. Failure modes: managers over-prescribe without codebase context, agents assume shared state that doesn't exist, and cross-agent messaging doesn't happen by default — [Cognition blog](https://cognition.com/blog/multi-agents-working)
- Cognition 2026, on personas: the post rejects persona prompting like "you're a senior software engineer" as gimmicky in favor of context engineering. Specialized agents' value comes from clean context and position in the loop, not persona (WebFetch summary of the post) — [Cognition blog](https://cognition.com/blog/multi-agents-working)
- A secondary analysis (jxnl.co, 11 Sep 2025) explains Cognition's no-multi-agent stance; it was not fetched — [jxnl.co](https://jxnl.co/writing/2025/09/11/why-cognition-does-not-use-multi-agent-systems/)

### Inferences
- The industry did not move from "multi-agent" to "single agent". It moved from **role-play pipelines** (agents defined by job title, passing artifacts down a chain) to **function-defined agents**: orchestrator plus parallel read-only workers, a clean-context verifier, and escalation to a stronger model. Each is defined by what context it sees and whether it may write.
- The common rule across Cognition, Anthropic and LangChain: parallelize reading and investigation, keep writing single-threaded, and spend extra agents on verification.

### Gaps
- No OpenAI engineering-blog position specific to role-based multi-agent was fetched. OpenAI's Swarm and Agents SDK handoffs are mentioned only via Cognition's 2025 post.
- Anthropic's "Building effective agents" (Dec 2024) was not fetched in this pass.
- The Latent Space podcast with Yan (28 May 2026) was not reviewed.

## Q5. What design patterns replaced role-play pipelines?

### Takeaway
The replacements, in order of evidence strength, are: (1) a single-threaded writer agent with strong context engineering and compaction; (2) orchestrator-worker with parallel, read-heavy subagents that each get an objective, output format, tool guidance and boundaries; (3) subagents used mainly for **context isolation**; (4) independent clean-context verification and review loops; (5) escalation to a stronger model; (6) centralized rather than independent topologies to contain error amplification. Roles survive only as *functional* boundaries (tools, context, write permission), not as job-title personas.

### Cited Findings
- Orchestrator-worker: a lead agent plans, saves the plan to memory, spawns parallel subagents with their own context windows, synthesizes, and runs a separate citation pass — [Anthropic, 13 Jun 2025](https://www.anthropic.com/engineering/multi-agent-research-system)
- Context isolation as the main reason for subagents: LangChain's docs describe context isolation as the primary reason to use subagents. Its Deep Agents post (Jan 2026) frames subagents as a fix for context bloat, keeping intermediate results out of the main window, plus parallel execution (search snippet) — [LangChain Deep Agents blog](https://blog.langchain.com/building-multi-agent-applications-with-deep-agents); [LangChain docs: subagents](https://docs.langchain.com/oss/python/langchain/multi-agent/subagents)
- Subagents in Claude Code (as described by Cognition, Jun 2025) answer well-defined questions without writing code, keeping investigative work out of the main agent's history — [Cognition, 12 Jun 2025](https://cognition.com/blog/dont-build-multi-agents)
- Single-threaded writes plus advisory agents (reviewer, smart friend, manager/child) — [Cognition, 22 Apr 2026](https://cognition.com/blog/multi-agents-working)
- Verification beats role fixes: a ChatDev verification step gave +15.6% vs +9.4% for a role-hierarchy fix. Verification failures are about 24% of all MAS failures — [Cemri et al. v3](https://arxiv.org/html/2503.13657v3)
- Centralized orchestration contains error amplification (4.4x vs 17.2x for independent agents) — [Google Research blog, 28 Jan 2026](https://research.google/blog/towards-a-science-of-scaling-agent-systems-when-and-why-agent-systems-work/)
- Adaptive routing: cascade between single-agent and multi-agent per request (+1.1-12% accuracy, up to −20% cost) — [Gao et al., May 2025](https://arxiv.org/abs/2505.18286v1). Architecture selection from task properties (tool count, decomposability) picks the best strategy 87% of the time — [Kim et al. 2512.08296](https://arxiv.org/abs/2512.08296)
- Effort scaling in prompts: one agent for simple tasks, many subagents only for complex breadth-first ones — [Anthropic, Jun 2025](https://www.anthropic.com/engineering/multi-agent-research-system)

### Inferences
- For a methodology like this repo's (roles such as `desarrollador`, `qa`, `disenador` in `.claude/agents/`), the evidence supports keeping such agents **only where they encode real boundaries**: tool restrictions, a read-only vs write split, a clean context for review, and project-specific pitfalls. The job-title persona itself is not supported by the evidence as a performance lever. This is inference; no study isolates the persona label in 2025-2026 coding agents.
- A QA/reviewer agent is the best-supported "role", because it maps to independent verification with a clean context (MAST +15.6%; Devin Review). A designer → developer → QA hand-off chain is the least supported, because it is sequential, write-heavy and context-dependent.

### Gaps
- No controlled 2025-2026 study compares "subagent with job-title persona" vs "subagent with the same task brief and tool restrictions but no persona" for coding. Persona-in-a-single-prompt research is out of scope here (covered by another researcher).
- "Skills" (on-demand instruction packages) as a replacement for role agents was not covered by any primary source fetched here. Vendor docs are out of scope.
