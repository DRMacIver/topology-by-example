---
name: "Countable closed pseudocharacter implies Hausdorff separation"
kind: implication
hypotheses: [countable-closed-pseudocharacter]
conclusion: t2
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.t2
---
## Statement

A space with [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md) is [Hausdorff](../properties/t2.md).

## Proof

For $x\ne y$, choose an open neighbourhood $U$ of $x$ whose
closure misses $y$. Then $U$ and the complement of its closure separate the points. $\blacksquare$
