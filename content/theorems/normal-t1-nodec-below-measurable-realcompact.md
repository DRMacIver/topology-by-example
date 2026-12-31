---
name: 'Normal $T_1$ nodec spaces below every measurable cardinal are realcompact'
kind: implication
hypotheses: [t1, normal, below-measurable, nodec]
conclusion: realcompact
status: lean
lean: TopologyByExample.NodecSpace.realcompact
lean_proof: "@TopologyByExample.NodecSpace.realcompact X t h1 h2 h3 h4"
---
## Statement

Every [normal](../properties/normal.md) [$T_1$](../properties/t1.md)
[nodec](../properties/nodec.md) space of cardinality
[below every measurable cardinal](../properties/below-measurable.md)
is [realcompact](../properties/realcompact.md).

## Proof

Each closed discrete subspace inherits the cardinality bound.
Apply the [closed discrete subspace test](normal-nodec-closed-discrete-realcompact-test.md).
$\blacksquare$
