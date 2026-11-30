---
name: Indiscrete spaces are compact
kind: implication
hypotheses: [indiscrete]
conclusion: compact
status: lean
lean: instance
cross_ids:
  pi-base: [T000198, T000251, T000650]
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is compact.

## Proof

Let $X$ be indiscrete and let $\mathcal{U}$ be an open cover of $X$. If $X$ is
empty, the empty subfamily covers it. Otherwise some member of $\mathcal{U}$ is
nonempty; the only nonempty open set of $X$ is $X$, so that member alone covers
$X$. $\blacksquare$
