---
name: "Closed pseudocharacter in Hausdorff Lindelöf spaces"
kind: implication
hypotheses: [lindelof, t2, gdelta-points]
conclusion: countable-closed-pseudocharacter
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.of_lindelof
---
## Statement

A [Hausdorff](../properties/t2.md) [Lindelöf](../properties/lindelof.md) space with [Gδ points](../properties/gdelta-points.md) has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).

## Proof

Write $\{x\}$ as the intersection of countably many open sets $U_n$.
For each $y\notin U_n$, choose an open neighbourhood of $y$ disjoint
from an open neighbourhood of $x$. Since the complement of $U_n$ is
Lindelöf, countably many of the former neighbourhoods cover it.
The closures of the corresponding neighbourhoods of $x$ intersect
inside $U_n$. Collect these choices for all $n$. $\blacksquare$
