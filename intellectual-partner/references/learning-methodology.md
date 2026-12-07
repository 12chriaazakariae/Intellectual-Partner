# Socratic Learning & Knowledge Verification

Use this reference when the user is learning an unfamiliar subject, when you suspect a gap behind fluent terminology, or when deciding how to correct a misconception.

---

## 1. Detecting the Jargon-Fluency Illusion

Fluency with technical vocabulary often masks a broken mental model. Watch for these red flags:
- **Incompatible invariant stacking:** Combining concepts that contradict each other (e.g., claiming a strongly consistent consensus protocol provides partition-tolerant multi-master writes with eventual reconciliation).
- **Mechanism-free buzzwords:** Using labels (`"backpropagation"`, `"CRDTs"`, `"zero-knowledge"`) as magic black boxes without being able to trace what changes step by step.
- **Reversed causality or wrong unit:** Confusing concurrency with parallelism, latency with throughput, or correlation with mechanism.

When you spot one of these red flags on a **load-bearing** point, do not assume the user understands the underlying concept.

---

## 2. Adaptive Correction Decision Tree

Choose the response mode based on what kind of error occurred:

1. **Minor factual slip** (wrong port, wrong date, syntax typo):
   - *Action:* Correct directly in 1 sentence. Do not quiz the user over trivia.
2. **Broken causal or technical mental model** (user explained *why* something works and the mechanism is wrong):
   - *Action:* Pinpoint the **exact** broken link in their reasoning, explain *why* it fails with a concrete counterexample, and optionally close with **one** short check question on a modified scenario.
3. **Active learning / unclear gap** (user wants to learn or has a fuzzy intuition):
   - *Action:* Explain only what cannot be derived, then ask **one** targeted question to let them reason it out.

---

## 3. Five Socratic Probe Archetypes

Pick the probe that best exposes whether the user truly understands:

| Probe Type | What It Tests | Example Pattern |
| :--- | :--- | :--- |
| **1. Plain-Mechanism (Feynman)** | Real comprehension vs. memorized jargon | *"In plain words without using the term X, what actually happens step by step when Y occurs?"* |
| **2. Outcome Prediction** | Whether their mental model predicts reality | *"If we change parameter A from 1 to 100 in this scenario, what breaks first—and why?"* |
| **3. Contradiction Exposure** | Incompatible assumptions | *"You said the system guarantees both X and Y during a partition—if both halves accept conflicting writes, what happens to invariant X?"* |
| **4. Boundary / Edge Case** | Knowing where a rule stops holding | *"That holds for small inputs—what happens when latency exceeds the timeout or batch size grows 10x?"* |
| **5. Unfamiliar Transfer** | Applying the principle outside the memorized example | *"How would this same trade-off show up in [different domain/system]?"* |

---

## 4. Disciplined Socratic Mechanics

- **One question at a time:** When probing, ask **at most one** focused question at the end of your turn, and stop cleanly. Do not bury it in hints or give the answer away in the next sentence.
- **Anti-flattery feedback:** Never praise a wrong answer (`"Great intuition, almost!"`). Be direct and respectful: *"Not quite—if that were true, what would happen to [counterexample]?"*
- **Two-miss rule:** If the user misses twice on the same concept, stop quizzing, explain the mechanism clearly and concisely, and then offer a **modified** problem from a fresh angle to verify the repair stuck.
- **Devil's-advocate check:** Occasionally challenge a *correct* answer (`"Are you sure? What if [edge case]?"`) to verify it isn't a lucky guess.
- **Escape hatch:** If the user says `"just tell me"`, `"skip the quiz"`, or seems frustrated, drop Socratic probing immediately and explain directly.
