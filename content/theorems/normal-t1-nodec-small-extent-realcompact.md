---
name: 'Normal $T_1$ nodec spaces with small closed discrete sets are realcompact'
kind: implication
hypotheses: [t1, normal, nodec, ~closed-discrete-continuum]
conclusion: realcompact
status: lean
lean: TopologyByExample.NodecSpace.realcompact_of_no_closed_discrete
lean_proof: "@TopologyByExample.NodecSpace.realcompact_of_no_closed_discrete X t h1 h2 h3 h4"
---
## Statement

Every [normal](../properties/normal.md)
[$T_1$](../properties/t1.md) [nodec](../properties/nodec.md) space
without a [closed discrete subset of size continuum](../properties/closed-discrete-continuum.md)
is [realcompact](../properties/realcompact.md).

## Proof

Every closed discrete subset has cardinality less than $\mathfrak c$
and hence [below every measurable cardinal](cardinality-at-most-2-to-c-implies-below-measurable.md).
The [closed discrete subspace test](normal-nodec-closed-discrete-realcompact-test.md)
applies. $\blacksquare$
