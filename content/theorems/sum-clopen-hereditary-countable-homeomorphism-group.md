---
name: Sums with a clopen-hereditary certificate and countable homeomorphism group
kind: transfer
operator: sum
clauses:
- - ~arg2.connected
  - ~arg1.t1
  - arg2.t1
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg1.connected
  - ~arg2.t1
  - arg1.t1
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg2.connected
  - ~arg1.t2
  - arg2.t2
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg1.connected
  - ~arg2.t2
  - arg1.t2
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg2.connected
  - ~arg1.compact
  - arg2.compact
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg1.connected
  - ~arg2.compact
  - arg1.compact
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg2.connected
  - ~arg1.metrizable
  - arg2.metrizable
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg1.connected
  - ~arg2.metrizable
  - arg1.metrizable
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg2.connected
  - ~arg1.finite
  - arg2.finite
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg1.connected
  - ~arg2.finite
  - arg1.finite
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg2.connected
  - ~arg1.separable
  - arg2.separable
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
- - ~arg1.connected
  - ~arg2.separable
  - arg1.separable
  - ~arg1.countable-homeomorphism-group
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.sum_clopenHereditary_countable_homeomorphism_group
---
## Statement

Let $P$ be one of the properties [$T_1$](../properties/t1.md), [Hausdorff](../properties/t2.md), [compact](../properties/compact.md), [metrizable](../properties/metrizable.md), [finite](../properties/finite.md) and [separable](../properties/separable.md). Suppose that one of $X$, $Y$ is [connected](../properties/connected.md) and does not have $P$, while the other has $P$.

Then $X \sqcup Y$ has a [countable homeomorphism group](../properties/countable-homeomorphism-group.md) if $X$ and $Y$ do.

## Proof

After relabelling if necessary, $Y$ is connected and lacks $P$, while $X$ has $P$. The property passes to clopen subspaces. In particular a countable dense set meets an open subspace in a dense set. For compactness use that the subspace is closed.

For a self-homeomorphism $h$ of the sum, the connected set $h(Y)$ lies in one summand. It cannot lie in $X$, since it would then be a clopen subspace of $X$ homeomorphic to $Y$. Hence $h(Y)\subseteq Y$, and applying this to $h^{-1}$ gives equality. Thus $h=f\sqcup g$ for self-homeomorphisms of the two summands. Conversely every such pair gives a homeomorphism, with composition and inversion coordinatewise.

A product of two countable groups is countable. $\blacksquare$
