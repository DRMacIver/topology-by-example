---
name: 'Nodec $R_1$ spaces of pointwise countable type have $\alpha_1$'
kind: implication
hypotheses: [nodec, r1, pointwise-countable-type]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_nodec_type
lean_proof: "@TopologyByExample.Alpha.one_of_nodec_type X t h1 (.inl h2) h3"
---
## Statement

Every [nodec](../properties/nodec.md) [$R_1$](../properties/r1.md)
space of [pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Every compact subspace [has $\alpha_1$](nodec-compact-subspace-selection.md).
Apply the [compact subspace test](pointwise-countable-type-compact-alpha-test.md)
for spaces of pointwise countable type. $\blacksquare$
