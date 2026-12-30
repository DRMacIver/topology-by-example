---
name: Every subspace without isolated points is rigid
status: lean
lean: TopologyByExample.ProjectiveParity.Family.rigid_subspace
order: 80
---
## Statement

Every subspace of $X$ without isolated points is [rigid](../../../properties/rigid.md).

## Proof

Let $e$ be a self-homeomorphism of a subspace $S$.
The set of points moved by $e$ is open in $S$ and has
[countable image](moved-image.md) in $X$. By injectivity the
set itself is countable. Since
[all countable subsets are closed](../countable-sets-closed.md),
every point of this open set is isolated in $S$. If $S$ has no
isolated points, then $e$ fixes every point. $\blacksquare$
