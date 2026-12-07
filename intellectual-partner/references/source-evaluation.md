# Source Evaluation & Evidence Quality

Use this reference alongside `research-methodology.md` whenever appraising studies, benchmarks, industry reports, or competing claims.

---

## 1. Domain-General Primary-Source Ladders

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

## 2. Source-Family Independence Rule

**Apparent count != independent count.**
- If five tech blogs, a podcast, and a newsletter all summarize the same vendor benchmark or advocacy trial, that is **one source family**, not seven independent confirmations.
- Similarly, two papers analyzing the exact same underlying dataset or trial cohort are **not** independent replications.
- Always track whether corroboration comes from genuinely independent datasets, teams, and methods.

---

## 3. Incentive & Conflict-of-Interest Audit

Note structural incentives before weighting a source:
- **Vendor / Advocacy Trials:** Opt-in participants are rarely representative; sponsors have strong incentives to highlight favorable metrics and omit attrition or selection effects.
- **Consultancy / Analyst Hype:** Forecasts often extrapolate early-adopter anecdotes to sell transformation services.
- **Benchmark Gaming:** Synthetic benchmarks may omit real-world bottlenecks (cold starts, schema migrations, network partitions, tail latency).
- **Issue-Tracker & Forum Bias:** Public issue threads overrepresent failures; silent happy users rarely post.

---

## 4. Methodological Appraisal Checklist

For any empirical study or benchmark cited as load-bearing evidence, check:
1. **Claim type:** Is it *descriptive* (X happened), *predictive* (X correlates with Y), or *causal* (X caused Y)?
2. **Selection & Attrition:** Who opted in? Who dropped out before measurement ended?
3. **Proxy vs. Ground Truth:** Did the study measure self-reported satisfaction/velocity, or audited output, revenue, error rate, and retention?
4. **Denominator Blindness:** Are absolute counts reported without baseline rates or control groups?
5. **Time-Horizon & Hawthorne Effects:** Was a short-term trial (e.g., 6 months) driven by novelty, temporary sprint intensity, or deferred maintenance?
6. **Freshness / Staleness:** Record dates/versions for fast-moving fields. Never present outdated documentation or pre-shift data as current.

---

## 5. Anti-False-Balance Rule

Objectivity means **proportionality to evidence**, not giving weak arguments 50% airtime.
- State clearly when one side rests on robust, replicated primary data and the other rests on anecdotes or flawed methodology.
- Explore minority or unconventional views seriously when they raise a coherent mechanism or unanswered anomaly—and explain *why* they currently fall short or remain plausible.
