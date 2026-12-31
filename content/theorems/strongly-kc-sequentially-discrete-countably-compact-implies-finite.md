---
name: Countably compact sequentially discrete strongly KC spaces are finite
kind: implication
hypotheses: [strongly-kc, sequentially-discrete, countably-compact]
conclusion: finite
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.finite_of_countablyCompact_of_stronglyKC
---
## Statement

A [countably compact](../properties/countably-compact.md),
[strongly KC](../properties/strongly-kc.md),
[sequentially discrete](../properties/sequentially-discrete.md)
space is [finite](../properties/finite.md).

## Proof

Apply the [finiteness of countably compact subsets](strongly-kc-sequentially-discrete-countably-compact-sets.md)
to the whole space. $\blacksquare$
