---
name: Closed pseudocharacter from a Lindelöf deleted square
kind: implication
hypotheses: [lindelof-deleted-square, t2]
conclusion: countable-closed-pseudocharacter
status: lean
lean: TopologyByExample.LindelofDeletedSquare.countableClosedPseudocharacter
---
## Statement

Every [Hausdorff](../properties/t2.md) space with a
[Lindelöf deleted square](../properties/lindelof-deleted-square.md)
has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).

## Proof

Take a [countable separating family](lindelof-deleted-square-separating.md)
of open sets. For each $x$, keep only the members containing $x$.
For any $y\ne x$, one of the retained sets has closure missing $y$.
Hence the intersection of their closures is $\{x\}$. $\blacksquare$
