---
name: 'Realcompactness of normal countably metacompact $\sigma$-discrete $T_1$ spaces with small closed discrete sets'
kind: implication
hypotheses: [normal, countably-metacompact, t1, sigma-discrete, ~closed-discrete-continuum]
conclusion: realcompact
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.realcompact_of_no_closed_discrete
lean_proof: "@TopologyByExample.SigmaDiscreteSpace.realcompact_of_no_closed_discrete X t h1 h2 h3 h4 h5"
---
## Statement

Every [normal](../properties/normal.md)
[countably metacompact](../properties/countably-metacompact.md)
[$T_1$](../properties/t1.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space without a
[closed discrete subset of size continuum](../properties/closed-discrete-continuum.md)
is [realcompact](../properties/realcompact.md).

## Proof

Each closed discrete subspace has size less than $\mathfrak c$,
hence [below every measurable cardinal](cardinality-at-most-2-to-c-implies-below-measurable.md).
Apply the [closed discrete subspace test](normal-countably-metacompact-sigma-discrete-realcompact-test.md).
$\blacksquare$
