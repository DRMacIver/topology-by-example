---
name: Sums with a clopen-hereditary certificate and topological group structures
kind: transfer
operator: sum
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg2.connected
  - ~arg1.t1
  - arg2.t1
  - ~result.admits-topological-group-structure
- - ~arg1.connected
  - ~arg2.t1
  - arg1.t1
  - ~result.admits-topological-group-structure
- - ~arg2.connected
  - ~arg1.t2
  - arg2.t2
  - ~result.admits-topological-group-structure
- - ~arg1.connected
  - ~arg2.t2
  - arg1.t2
  - ~result.admits-topological-group-structure
- - ~arg2.connected
  - ~arg1.compact
  - arg2.compact
  - ~result.admits-topological-group-structure
- - ~arg1.connected
  - ~arg2.compact
  - arg1.compact
  - ~result.admits-topological-group-structure
- - ~arg2.connected
  - ~arg1.metrizable
  - arg2.metrizable
  - ~result.admits-topological-group-structure
- - ~arg1.connected
  - ~arg2.metrizable
  - arg1.metrizable
  - ~result.admits-topological-group-structure
- - ~arg2.connected
  - ~arg1.finite
  - arg2.finite
  - ~result.admits-topological-group-structure
- - ~arg1.connected
  - ~arg2.finite
  - arg1.finite
  - ~result.admits-topological-group-structure
- - ~arg2.connected
  - ~arg1.separable
  - arg2.separable
  - ~result.admits-topological-group-structure
- - ~arg1.connected
  - ~arg2.separable
  - arg1.separable
  - ~result.admits-topological-group-structure
status: lean
lean: TopologyByExample.HomeoGroups.sum_clopenHereditary_not_topological_group
---
## Statement

Let $P$ be one of the properties [$T_1$](../properties/t1.md), [Hausdorff](../properties/t2.md), [compact](../properties/compact.md), [metrizable](../properties/metrizable.md), [finite](../properties/finite.md) and [separable](../properties/separable.md). Suppose that one of $X$, $Y$ is [connected](../properties/connected.md) and does not have $P$, while the other has $P$.

If $X$ and $Y$ are nonempty, $X \sqcup Y$ [admits no topological group structure](../properties/admits-topological-group-structure.md).

## Proof

After relabelling if necessary, $Y$ is connected and lacks $P$, while $X$ has $P$. The property passes to clopen subspaces. In particular a countable dense set meets an open subspace in a dense set. For compactness use that the subspace is closed.

For a self-homeomorphism $h$ of the sum, the connected set $h(Y)$ lies in one summand. It cannot lie in $X$, since it would then be a clopen subspace of $X$ homeomorphic to $Y$. Hence $h(Y)\subseteq Y$, and applying this to $h^{-1}$ gives equality. Thus $h=f\sqcup g$ for self-homeomorphisms of the two summands.

In a topological group every left translation is a homeomorphism, and one of them carries a given point of $X$ to a given point of $Y$. $\blacksquare$
