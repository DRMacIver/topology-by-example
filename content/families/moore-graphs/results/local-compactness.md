---
name: 'Local compactness at the vertices'
order: 10
status: lean
lean: TopologyByExample.MooreGraphs.Data.locallyCompact_iff
---
## Statement

The space $X(A)$ is [locally compact](../../../properties/locally-compact.md)
if and only if at every vertex some star differs only finitely from
each later star.

## Proof

*Sufficiency.* Each such star and every later star there is
[compact](compact-stars.md). Edges have compact singleton
neighbourhoods.

*Necessity.* A compact neighbourhood of $v_x$ contains a star
$B(x,k)$. This star is [closed](../values/zero-dimensional.md),
hence compact. Apply the [compact star criterion](compact-stars.md). $\blacksquare$
