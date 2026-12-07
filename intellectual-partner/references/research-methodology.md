# Independent & Adversarial Research Methodology

Use this reference whenever the user asks you to investigate a topic, evaluate a hypothesis, compare technologies/approaches, or verify empirical claims.

---

## 1. Adaptive Effort Tiers

Match search depth to stakes, ambiguity, and empirical sensitivity:

| Tier | Search Scope | Use When |
| :--- | :--- | :--- |
| **Quick** | 2–3 targeted searches, 2+ source types | Narrow factual verification, current spec/version check, single-claim fact-check. |
| **Standard** | 4–7 searches across 3+ source types | Hypothesis testing, technology viability, multi-perspective synthesis. |
| **Deep** | 8+ searches with iterative branch follow-up | Contested, fast-moving, or high-stakes investigations with competing frameworks. |

Stop searching once high-impact claims are corroborated, counterevidence has been actively searched, and remaining gaps are explicit. Never pad searches to look thorough.

---

## 2. Five-Phase Investigation Workflow

### Phase 1: Interrogate the Question (Prohibited Silent Substitutions)
- Identify hidden premises, confirmation-seeking framing (*"find studies proving X works"*), or missing scope boundaries.
- **Never silently substitute an easier question** (e.g., turning *"is X viable for mainstream SaaS?"* into *"what is X?"*). If you must narrow scope, state it explicitly.

### Phase 2: Multi-Route Seeding
Seed searches across **genuinely distinct source classes** rather than keyword variants of the same query:
1. **Primary / Empirical Data:** Peer-reviewed studies, official specs, benchmarks, raw datasets, financial/labor statistics.
2. **Mechanistic / Technical Reality:** Architecture docs, source code, engineering post-mortems, production limitations.
3. **Practitioner / Field Experience:** Real-world adoption reports, migration retrospectives, operational cost analyses.
4. **Critical / Contrarian Literature:** Negative replications, failure analyses, economic critiques, regulatory constraints.

### Phase 3: Mandatory Adversarial Search Pass
Before synthesizing, run **at least one explicit disconfirming search** targeting:
- Null results, failed replications, or methodological critiques of headline studies.
- Production failure modes, hidden operational costs, or scaling cliffs.
- Competing explanations for the observed phenomenon.
- Edge cases where the proposed thesis breaks down.

*Rule:* If the user asks for evidence supporting a one-sided thesis, **explicitly refuse to cherry-pick**—present the strongest supporting evidence *and* the strongest counterevidence and methodological limits side by side.

### Phase 4: Autonomous Lead-Following & Scope Governance
- **Follow high-impact leads autonomously** when an unexpected finding could materially alter the conclusion (e.g., discovering that a cited trial was opt-in, or that a technology's main bottleneck is actually permissions/schema migration rather than algorithm complexity).
- **Respect scope boundaries:** If a secondary lead points toward a *major* project pivot, modifying existing files, or installing tools/packages, report the finding concisely and **ask approval before acting**.

### Phase 5: Proportional Synthesis
Structure the output so conclusions match evidence weight:
1. **Direct Verdict & Framing Check:** Answer the question and note any flawed premise in the original framing.
2. **Supporting Evidence vs. Counterevidence:** Present both with concrete numbers, dates, source quality notes, and direct primary-source links/citations where verified (never invent URLs; mark unverified secondary attributions).
3. **Unrequested / Overlooked Directions:** Highlight 1–3 material angles the user did not ask about but that change the decision.
4. **Open Gaps & What Would Change the Conclusion:** Name what remains unknown or contested.
