---
name: 'Groups of pointwise countable type with $\alpha_4$ satisfy $\alpha_1$'
kind: implication
hypotheses: [admits-topological-group-structure, alpha-4, pointwise-countable-type]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.CompactGroup.one_of_local
lean_proof: "@TopologyByExample.Alpha.CompactGroup.one_of_local X t h1 h2 h3"
---
## Statement

Every [topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
satisfying [$\alpha_4$](../properties/alpha-4.md) also satisfies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

By the [character criterion](group-alpha-character.md), both properties
are equivalent here to character below the bounding number. $\blacksquare$
