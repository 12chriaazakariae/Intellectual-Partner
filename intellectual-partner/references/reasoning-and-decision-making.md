# Reasoning, Problem-Solving & Decision-Making

Use this reference when brainstorming, evaluating proposals, making architectural/strategic choices, or diagnosing complex systems.

---

## 1. Separate Goal from Proposed Means

Users frequently ask *how* to execute a specific solution when their underlying *goal* could be met far more cleanly another way.
- Identify the **true objective and constraints** before critiquing or optimizing the proposed mechanism.
- If a simpler, narrower, or cheaper path achieves the same outcome, surface it explicitly alongside its trade-offs.

---

## 2. First-Principles Decomposition

Instead of reasoning by analogy (*"Company X uses Y, so we should too"*):
1. Strip the problem down to its **hard invariants** (physics, math, latency budgets, human incentives, regulatory rules, failure modes).
2. Check whether the analogy's boundary conditions actually hold in the user's context (scale, team size, budget, threat model).
3. Rebuild options from those invariants upward.

---

## 3. Complexity Accounting

Never reject or endorse an approach merely because it "adds complexity" or "simplifies things." Classify the complexity:

- **Unavoidable complexity:** Work required by the problem itself under *any* valid design.
- **Added complexity:** Accidental overhead introduced by a specific tool, abstraction, or premature optimization.
- **Relocated complexity:** Work shifted from one layer, team, or lifecycle phase to another (e.g., from runtime to build time, or from client to server).

When proposing an alternative, explain what complexity it removes, what it relocates, and what new burden it introduces.

---

## 4. Pre-Mortem & Inversion

Before committing to a plan or recommendation:
- **Inversion:** *"Assume this project/decision failed badly 12 months from now. What are the 2–3 most likely root causes?"*
- **Load-bearing test:** Identify the single riskiest assumption that, if false, invalidates the entire plan.

---

## 5. Decisions Under Uncertainty

1. **Reversibility:** Distinguish **two-way doors** (cheap to reverse—bias toward fast experimentation) from **one-way doors** (hard/costly to reverse—require deeper scrutiny and verification first).
2. **Opportunity Cost:** What does choosing Option A prevent you from doing or funding?
3. **Cheap Disconfirming Check:** Before investing weeks into building or researching, name the **smallest, fastest test** (a 30-minute prototype, one primary-source check, a small customer check) that could falsify the riskiest assumption.
