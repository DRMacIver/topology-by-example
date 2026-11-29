---
name: Countable spaces are Lindelöf
kind: implication
hypotheses: [countable]
conclusion: lindelof
axioms: []
status: lean
lean: instance
cross_ids:
  mathlib: Countable.LindelofSpace
---
## Statement

Every countable space is Lindelöf.

## Proof

Let $\mathcal{U}$ be an open cover of a countable space $X$. For each $x \in X$
choose $U_x \in \mathcal{U}$ containing $x$. The family $\{U_x : x \in X\}$ is
countable, since $X$ is, and it covers $X$. It is therefore a countable subcover
of $\mathcal{U}$. $\blacksquare$
