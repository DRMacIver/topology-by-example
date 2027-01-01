---
name: 'The partial transversal dichotomy implies $\alpha_1$ in groups of pointwise countable type'
kind: implication
hypotheses: [admits-topological-group-structure, partial-transversal-dichotomy, pointwise-countable-type]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.Transversal.one_of_group
lean_proof: "TopologyByExample.Alpha.Transversal.one_of_group (.inr h2) (.inl h3)"
---
## Statement

A [topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
with the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

By the [cube criterion](transversal-cube-group.md) the group has
character below $\mathfrak b$. Such a space
[has $\alpha_1$](character-bounding-number-alpha-one.md). $\blacksquare$
