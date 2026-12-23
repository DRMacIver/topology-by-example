---
name: K-analytic spaces are Lindelöf
kind: implication
hypotheses: [k-analytic]
conclusion: lindelof
status: lean
lean: TopologyByExample.CompactlyAnalytic.lindelofSpace
---
## Statement

Every [K-analytic](../properties/k-analytic.md) space is [Lindelöf](../properties/lindelof.md).

## Proof

Let $(K_f)$ be a family of compact sets as in the definition. Given an open cover, choose for each $f$ a finite subfamily that
covers $K_f$. It also covers $K_g$ for all $g$ in some neighbourhood $V_f$ of $f$. Baire space is second countable, so it is covered by
countably many of the neighbourhoods $V_f$. The union of the corresponding finite subfamilies is a countable subcover. $\blacksquare$
