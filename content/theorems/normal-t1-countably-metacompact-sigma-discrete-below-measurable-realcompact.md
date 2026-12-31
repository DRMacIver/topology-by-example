---
name: 'Realcompactness of normal countably metacompact $\sigma$-discrete $T_1$ spaces below every measurable cardinal'
kind: implication
hypotheses: [normal, countably-metacompact, t1, sigma-discrete, below-measurable]
conclusion: realcompact
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.realcompact
lean_proof: "@TopologyByExample.SigmaDiscreteSpace.realcompact X t h1 h2 h3 h4 h5"
---
## Statement

Every [normal](../properties/normal.md)
[countably metacompact](../properties/countably-metacompact.md)
[$T_1$](../properties/t1.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space of
cardinality [below every measurable cardinal](../properties/below-measurable.md)
is [realcompact](../properties/realcompact.md).

## Proof

The cardinal bound holds for all subsets, so the
[closed discrete subspace test](normal-countably-metacompact-sigma-discrete-realcompact-test.md)
applies. $\blacksquare$
