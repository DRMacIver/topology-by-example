---
name: Sums with a clopen-hereditary certificate and homeomorphism fixed-point property
kind: transfer
operator: sum
clauses:
- - ~arg2.connected
  - ~arg1.t1
  - arg2.t1
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.connected
  - ~arg1.t1
  - arg2.t1
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.t1
  - arg1.t1
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.t1
  - arg1.t1
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.connected
  - ~arg1.t2
  - arg2.t2
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.connected
  - ~arg1.t2
  - arg2.t2
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.t2
  - arg1.t2
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.t2
  - arg1.t2
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.connected
  - ~arg1.compact
  - arg2.compact
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.connected
  - ~arg1.compact
  - arg2.compact
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.compact
  - arg1.compact
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.compact
  - arg1.compact
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.connected
  - ~arg1.metrizable
  - arg2.metrizable
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.connected
  - ~arg1.metrizable
  - arg2.metrizable
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.metrizable
  - arg1.metrizable
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.metrizable
  - arg1.metrizable
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.connected
  - ~arg1.finite
  - arg2.finite
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.connected
  - ~arg1.finite
  - arg2.finite
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.finite
  - arg1.finite
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.finite
  - arg1.finite
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.connected
  - ~arg1.separable
  - arg2.separable
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg2.connected
  - ~arg1.separable
  - arg2.separable
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.separable
  - arg1.separable
  - ~arg1.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
- - ~arg1.connected
  - ~arg2.separable
  - arg1.separable
  - ~arg2.homeomorphism-fixed-point-property
  - result.homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.sum_clopenHereditary_homeomorphism_fixed_point_property
---
## Statement

Let $P$ be one of the properties [$T_1$](../properties/t1.md), [Hausdorff](../properties/t2.md), [compact](../properties/compact.md), [metrizable](../properties/metrizable.md), [finite](../properties/finite.md) and [separable](../properties/separable.md). Suppose that one of $X$, $Y$ is [connected](../properties/connected.md) and does not have $P$, while the other has $P$.

If $X$ or $Y$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md), so does $X \sqcup Y$.

## Proof

Each of the six properties passes from a space to its clopen subspaces. Say $Y$ is connected without $P$ and $X$ has $P$, and let $h$ be a homeomorphism of $X \sqcup Y$ onto itself. The image $h(Y)$ is connected, so it lies in one of the two clopen summands. If it lay in $X$, it would be a clopen subspace of $X$ homeomorphic to $Y$, and $Y$ would have $P$. So $h(Y) \subseteq Y$; applying this to $h^{-1}$ as well gives $h(Y) = Y$ and $h(X) = X$. Hence every homeomorphism of $X \sqcup Y$ is $f \sqcup g$ for homeomorphisms $f$ of $X$ and $g$ of $Y$, and every such pair gives one: $\operatorname{Homeo}(X \sqcup Y) \cong \operatorname{Homeo}(X) \times \operatorname{Homeo}(Y)$.

A fixed point of $f$ or of $g$ is a fixed point of $f \sqcup g$. $\blacksquare$
