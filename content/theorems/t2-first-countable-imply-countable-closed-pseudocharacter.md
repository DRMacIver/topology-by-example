---
name: "Closed pseudocharacter from a countable local base"
kind: implication
hypotheses: [t2, first-countable]
conclusion: countable-closed-pseudocharacter
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.of_firstCountable
---
## Statement

Every [first-countable](../properties/first-countable.md) [Hausdorff](../properties/t2.md) space has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).

## Proof

Take a countable open base at $x$. For any $y\ne x$ separate
the two points by open sets. The neighbourhood of $x$ contains a
basic neighbourhood whose closure misses $y$. $\blacksquare$
