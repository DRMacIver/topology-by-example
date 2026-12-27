---
name: "Regularity and countable closed pseudocharacter"
kind: implication
hypotheses: [regular, t1, gdelta-points]
conclusion: countable-closed-pseudocharacter
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.of_regular
---
## Statement

A [regular](../properties/regular.md) [T₁](../properties/t1.md) space with [Gδ points](../properties/gdelta-points.md) has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).

## Proof

Express $\{x\}$ as the intersection of countably many open sets.
Inside each choose an open neighbourhood of $x$ whose closure is
still contained in the given set. These closures intersect in $\{x\}$. $\blacksquare$
