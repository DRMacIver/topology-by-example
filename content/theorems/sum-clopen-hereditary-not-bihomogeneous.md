---
name: Sums with a clopen-hereditary certificate and bihomogeneity
kind: transfer
operator: sum
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg2.connected
  - ~arg1.t1
  - arg2.t1
  - ~result.bihomogeneous
- - ~arg1.connected
  - ~arg2.t1
  - arg1.t1
  - ~result.bihomogeneous
- - ~arg2.connected
  - ~arg1.t2
  - arg2.t2
  - ~result.bihomogeneous
- - ~arg1.connected
  - ~arg2.t2
  - arg1.t2
  - ~result.bihomogeneous
- - ~arg2.connected
  - ~arg1.compact
  - arg2.compact
  - ~result.bihomogeneous
- - ~arg1.connected
  - ~arg2.compact
  - arg1.compact
  - ~result.bihomogeneous
- - ~arg2.connected
  - ~arg1.metrizable
  - arg2.metrizable
  - ~result.bihomogeneous
- - ~arg1.connected
  - ~arg2.metrizable
  - arg1.metrizable
  - ~result.bihomogeneous
- - ~arg2.connected
  - ~arg1.finite
  - arg2.finite
  - ~result.bihomogeneous
- - ~arg1.connected
  - ~arg2.finite
  - arg1.finite
  - ~result.bihomogeneous
- - ~arg2.connected
  - ~arg1.separable
  - arg2.separable
  - ~result.bihomogeneous
- - ~arg1.connected
  - ~arg2.separable
  - arg1.separable
  - ~result.bihomogeneous
status: lean
lean: TopologyByExample.HomeoGroups.sum_clopenHereditary_not_bihomogeneous
---
## Statement

Let $P$ be one of the properties [$T_1$](../properties/t1.md), [Hausdorff](../properties/t2.md), [compact](../properties/compact.md), [metrizable](../properties/metrizable.md), [finite](../properties/finite.md) and [separable](../properties/separable.md). Suppose that one of $X$, $Y$ is [connected](../properties/connected.md) and does not have $P$, while the other has $P$.

If $X$ and $Y$ are nonempty, $X \sqcup Y$ is not [bihomogeneous](../properties/bihomogeneous.md).

## Proof

Each of the six properties passes from a space to its clopen subspaces. Say $Y$ is connected without $P$ and $X$ has $P$, and let $h$ be a homeomorphism of $X \sqcup Y$ onto itself. The image $h(Y)$ is connected, so it lies in one of the two clopen summands. If it lay in $X$, it would be a clopen subspace of $X$ homeomorphic to $Y$, and $Y$ would have $P$. So $h(Y) \subseteq Y$; applying this to $h^{-1}$ as well gives $h(Y) = Y$ and $h(X) = X$. Hence every homeomorphism of $X \sqcup Y$ is $f \sqcup g$ for homeomorphisms $f$ of $X$ and $g$ of $Y$, and every such pair gives one: $\operatorname{Homeo}(X \sqcup Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$.

No homeomorphism interchanges a point of $X$ with a point of $Y$. $\blacksquare$
