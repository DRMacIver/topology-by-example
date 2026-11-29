---
name: Compact spaces are Lindelöf
kind: implication
hypotheses: [compact]
conclusion: lindelof
axioms: []
status: lean
lean: instance
cross_ids:
  mathlib: instLindelofSpaceOfCompactSpace
---
## Statement

Every compact space is Lindelöf.

## Proof

Let $\mathcal{U}$ be an open cover of a compact space $X$. It has a finite
subcover, and a finite subcover is countable. $\blacksquare$
