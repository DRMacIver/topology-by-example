---
name: Under GCH, nonisolated points have the same closure traces
kind: general
concerns: {properties: [toronto, has-isolated-point, finite]}
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoTraces.uniform_gch
---
## Statement

Assume [GCH](../axioms/gch.md). In an infinite
[Toronto space](../properties/toronto.md) with an isolated point,
all nonisolated points have the same
[label](toronto-counting-traces.md) on the isolated points.

## Proof

Suppose there is a nonisolated point. Write $\kappa$ for the
cardinality of the space and $\mu$ for the number of isolated
points. Then $\mu<\kappa$, since otherwise the space would be
homeomorphic to a discrete subspace. The isolated points are
[dense](toronto-isolates-dense.md). If $\mu$ is infinite then
$\mu^\mu=2^\mu=\mu^+\le\kappa$, while for finite $\mu$ the
number of self-maps is finite. Either way
[the number of labels is less than $\kappa$](toronto-counting-traces.md),
so [all labels coincide](toronto-uniform-traces.md). $\blacksquare$
