---
name: 'Nodec $k_1$-Hausdorff spaces of pointwise countable type have $\alpha_1$'
kind: implication
hypotheses: [nodec, k1-hausdorff, pointwise-countable-type]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_nodec_type
lean_proof: "@TopologyByExample.Alpha.one_of_nodec_type X t h1 (.inr h2) h3"
---
## Statement

Every [nodec](../properties/nodec.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [compact subspace test](pointwise-countable-type-compact-alpha-test.md)
reduces the problem to compact subspaces. Each of these
[has $\alpha_1$](nodec-compact-subspace-selection.md). $\blacksquare$
