---
name: 'Every cofinite layer extension is Baire'
kind: transfer
operator: cofinite-layer
clauses:
  - [result.baire]
status: lean
lean: TopologyByExample.CofiniteLayer.baire
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) of any
space is [Baire](../properties/baire.md).

## Proof

A dense open set is nonempty, so it omits only finitely many points
of the added layer $D$. A countable intersection of dense open sets
therefore misses at most countably many points of $D$. Since $D$ is
uncountable and every nonempty open set contains all but finitely many
points of $D$, this intersection is dense. $\blacksquare$
