---
name: σ-compact spaces are Lindelöf
kind: implication
hypotheses: [sigma-compact]
conclusion: lindelof
status: lean
lean: instance
cross_ids:
  pi-base: [T000122]
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) space is Lindelöf.

## Proof

Let $X = \bigcup_n K_n$ with each $K_n$ compact, and let $\mathcal{U}$ be an
open cover of $X$. For each $n$ the members of $\mathcal{U}$ cover $K_n$, so
finitely many of them cover $K_n$. The union over $n$ of these finite families
is a countable subfamily of $\mathcal{U}$ covering $X$. $\blacksquare$
