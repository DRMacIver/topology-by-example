---
name: Isolated points below measurable cardinals under weak compact-boundedness
kind: implication
hypotheses: [submaximal, weakly-compact-bounded, below-measurable]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SubmaximalSpace.denseIsolated_of_weaklyCompactBounded
---
## Statement

Every [weakly compact-bounded](../properties/weakly-compact-bounded.md)
[submaximal](../properties/submaximal.md) space of
[cardinality below every measurable cardinal](../properties/below-measurable.md)
has [dense isolated points](../properties/dense-isolated-points.md).

## Proof

Suppose some nonempty open set $U$ contains no isolated points.
As a subspace, $U$ is [submaximal](subspace-submaximal.md) and
has no isolated points, so is
[anticompact](submaximal-crowded-implies-anticompact.md).
It is also weakly compact-bounded. Indeed, for a sequence of nonempty
open sets in $U$, take a compact set $K$ in the whole space meeting
infinitely many of them. Then $K\cap U$ is
[finite](submaximal-compact-nonisolated.md), so is a compact witness
in $U$.

Consequently $U$ is [Baire](anticompact-weakly-compact-bounded-imply-baire.md)
and has [countably many regular open sets](anticompact-weakly-compact-bounded-imply-countable-regular-opens.md).
It inherits the cardinal bound and hence is
[σ-discrete](submaximal-countable-regular-opens-below-measurable-imply-sigma-discrete.md).
It is also [$T_{1/2}$](submaximal-implies-t-half.md), hence
[$T_D$](t-half-implies-t-d.md). It must then have
[dense isolated points](sigma-discrete-t-d-baire-imply-dense-isolated-points.md),
a contradiction. $\blacksquare$
