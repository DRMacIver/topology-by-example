---
name: Path connected Polish groups are locally path connected
kind: implication
hypotheses: [completely-metrizable, separable, path-connected, admits-topological-group-structure]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.PolishGroup.locallyPathConnectedSpace_of_admitsGroup
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md),
[separable](../properties/separable.md), [path connected](../properties/path-connected.md)
space that [admits a topological group structure](../properties/admits-topological-group-structure.md)
is [locally path connected](../properties/locally-path-connected.md).

## Proof

Choose a compatible group operation and write $G$ for the resulting
Polish group. Fix an open set $U$ and a point $x\in U$. The paths in
the [based path group](polish-based-path-group.md) whose ranges lie
in $x^{-1}U$ form an open set by compactness of $[0,1]$. Their endpoints
form an [open set](polish-group-path-endpoint.md) in $G$.

Left translation by $x$ carries this set of endpoints onto the path
component of $x$ in $U$. Indeed, it carries the corresponding paths
onto precisely the paths in $U$ starting at $x$, with inverse translation
by $x^{-1}$. Hence the component is open. These components form a
[base of open path connected sets](../properties/locally-path-connected.md).
$\blacksquare$
