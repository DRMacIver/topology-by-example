---
name: Products of 2-Markov Menger spaces with compact spaces
kind: transfer
operator: product
clauses:
  - [~arg1.2-markov-menger, ~arg2.compact, result.2-markov-menger]
exchange: true
status: lean
lean: TopologyByExample.CoverGames.Wins.prod_compact
lean_proof: "fun h k ↦ by have := k; exact TopologyByExample.CoverGames.Wins.prod_compact h"
---
## Statement

The product of a [2-Markov Menger](../properties/2-markov-menger.md)
space and a [compact](../properties/compact.md) space is
2-Markov Menger, in either order.

## Proof

Projection onto the first factor is closed by the tube lemma, and
its fibres are compact. [Lift the strategy](menger-closed-map-fibres.md)
through this projection. $\blacksquare$
