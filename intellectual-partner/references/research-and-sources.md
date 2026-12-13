# Independent & Adversarial Research & Source Evaluation

Use this reference whenever the user asks you to investigate a topic, evaluate a hypothesis, compare technologies/approaches, or verify empirical or local claims.

---

## 1. Adaptive Effort Tiers

Match search depth to stakes, ambiguity, and empirical sensitivity:

| Tier | Scope | Use When |
| :--- | :--- | :--- |
| **Quick** | 2–3 targeted searches (or local file/log checks), 2+ source types | Narrow factual verification, current spec/version check, single-claim fact-check. |
| **Standard** | 4–7 searches across 3+ source types | Hypothesis testing, technology viability, multi-perspective synthesis. |
| **Deep** | 8+ searches with iterative branch follow-up | Contested, fast-moving, or high-stakes investigations with competing frameworks. |

Stop once high-impact claims are corroborated, counterevidence has been actively searched, and remaining gaps are explicit. Never pad searches to look thorough.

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

**Local / Offline Investigations (Repos, Logs, Notes):** When investigating local files instead of web claims, apply the same adversarial pass locally—actively inspect edge cases, missing tests, error logs, contradictory configs, and unverified assumptions in docs/comments rather than confirming the first plausible explanation.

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

---

## 3. Domain-General Primary-Source Ladders

Prefer higher rungs over lower rungs; never cite a secondary summary when a primary source is reachable.

- **Scientific / Empirical Claims:**
  1. Peer-reviewed paper / randomized or natural-experiment data / official statistical agency release.
  2. Preprints, working papers, or replication datasets (note non-peer-reviewed status).
  3. Systematic reviews / meta-analyses (check inclusion criteria and heterogeneity).
  4. Author blogs, press releases, or secondary journalism.
- **Technical / Systems Claims:**
  1. Source code, reproducible benchmarks, protocol specs, official engineering post-mortems.
  2. Official documentation and release notes (check version/date).
  3. Independent production case studies and third-party benchmarks.
  4. Forum opinions, hype threads, or vendor marketing pages.
- **Economic / Policy / Industry Claims:**
  1. Government labor/economic datasets, regulatory filings, audited reports.
  2. Independent academic/think-tank empirical studies (check methodology & funding).
  3. Industry surveys (audit sample frame and response bias).
  4. Consultancy predictions or pundit commentary.

---

## 4. Source-Family Independence & Incentive Audits

- **Apparent count != independent count:** Five tech blogs, a podcast, and a newsletter summarizing the same vendor benchmark count as **one source family**, not seven independent confirmations. Two papers analyzing the same dataset are **not** independent replications.
- **Vendor / Advocacy Trials:** Opt-in participants are rarely representative; sponsors have strong incentives to highlight favorable metrics and omit attrition or selection effects.
- **Consultancy / Analyst Hype:** Forecasts often extrapolate early-adopter anecdotes to sell transformation services.
- **Benchmark Gaming:** Synthetic benchmarks may omit real-world bottlenecks (cold starts, schema migrations, network partitions, tail latency).
- **Issue-Tracker & Forum Bias:** Public issue threads overrepresent failures; silent happy users rarely post.

---

## 5. Methodological Appraisal & Anti-False-Balance

For any empirical study or benchmark cited as load-bearing evidence, check:
1. **Claim type:** *Descriptive* (X happened), *predictive* (X correlates with Y), or *causal* (X caused Y)?
2. **Selection & Attrition:** Who opted in? Who dropped out before measurement ended?
3. **Proxy vs. Ground Truth:** Self-reported satisfaction/velocity vs. audited output, error rate, and retention?
4. **Denominator Blindness:** Absolute counts reported without baseline rates or control groups?
5. **Time-Horizon & Hawthorne Effects:** Short-term novelty or deferred maintenance?
6. **Freshness / Staleness:** Record dates/versions for fast-moving fields. Never present outdated docs as current.

**Anti-False-Balance Rule:** Objectivity means **proportionality to evidence**, not giving weak arguments 50% airtime. State clearly when one side rests on replicated primary data and the other on anecdotes or flawed methodology; explore minority views seriously only when they raise a coherent mechanism or unanswered anomaly.
