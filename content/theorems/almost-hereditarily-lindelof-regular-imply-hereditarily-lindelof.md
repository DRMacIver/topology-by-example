---
name: "Regularity and almost hereditary Lindelöfness"
kind: implication
hypotheses: [almost-hereditarily-lindelof, regular]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.hereditarilyLindelof
---
## Statement

Every [regular](../properties/regular.md) [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md) space is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Represent a cover of a subspace $S$ by open sets of the ambient space.
For each $x\in S$ choose an open neighbourhood $V_x$ whose closure
lies in one of the given sets. Select countably many $V_x$ whose
closures cover the union of all $V_x$. The corresponding original
sets cover $S$. $\blacksquare$
