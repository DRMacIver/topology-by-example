---
name: Separability from compact neighbourhoods and a $G_\delta$ diagonal
kind: implication
hypotheses: [weakly-locally-compact, weakly-lindelof, gdelta-diagonal]
conclusion: separable
status: lean
lean: TopologyByExample.GDeltaSpace.separable_of_weaklyLindelof_diagonal
---
## Statement

A [weakly locally compact](../properties/weakly-locally-compact.md),
[weakly Lindelöf](../properties/weakly-lindelof.md) space with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) is
[separable](../properties/separable.md).

## Proof

Cover the space by interiors of compact neighbourhoods and select
countably many with dense union. The corresponding compact sets have
[countable networks](compact-subspace-diagonal-network.md).
Choosing a point of each nonempty network member gives a countable
dense set in each of these compact sets. The union of the chosen
sets is countable and dense in the whole space. $\blacksquare$
