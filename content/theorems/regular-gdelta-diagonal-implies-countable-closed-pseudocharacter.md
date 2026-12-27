---
name: "Sections of a regular Gδ-diagonal"
kind: implication
hypotheses: [regular-gdelta-diagonal]
conclusion: countable-closed-pseudocharacter
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.closedPoints
---
## Statement

A space with [a regular Gδ-diagonal](../properties/regular-gdelta-diagonal.md) has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).

## Proof

Pull the open neighbourhoods of the diagonal back by $y\mapsto(y,x)$.
The closure of each inverse image lies inside the inverse image of the
closure, so the resulting closures intersect in $\{x\}$. $\blacksquare$
