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

Each of the six properties passes from a space to its clopen subspaces. Say $Y$ is connected without $P$ and $X$ has $P$, and let $h$ be a homeomorphism of $X \sqcup Y$ onto itself. The image $h(Y)$ is connected, so it lies in one of the two clopen summands. If it lay in $X$, it would be a clopen subspace of $X$ homeomorphic to $Y$, and $Y$ would have $P$. So $h(Y) \subseteq Y$; applying this to $h^{-1}$ as well gives $h(Y) = Y$ and $h(X) = X$. Hence every homeomorphism of $X \sqcup Y$ is $f \sqcup g$ for homeomorphisms $f$ of $X$ and $g$ of $Y$, and every such pair gives one: $\operatorname{Homeo}(X \sqcup Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$.

In a topological group every left translation is a homeomorphism, and one of them carries a given point of $X$ to a given point of $Y$. $\blacksquare$
