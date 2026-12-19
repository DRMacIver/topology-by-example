---
name: Sums with a clopen-hereditary certificate and strong 2-homogeneity
kind: transfer
operator: sum
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~arg2.connected
  - ~arg1.t1
  - arg2.t1
  - ~result.strongly-2-homogeneous
- - ~arg1.connected
  - ~arg2.t1
  - arg1.t1
  - ~result.strongly-2-homogeneous
- - ~arg2.connected
  - ~arg1.t2
  - arg2.t2
  - ~result.strongly-2-homogeneous
- - ~arg1.connected
  - ~arg2.t2
  - arg1.t2
  - ~result.strongly-2-homogeneous
- - ~arg2.connected
  - ~arg1.compact
  - arg2.compact
  - ~result.strongly-2-homogeneous
- - ~arg1.connected
  - ~arg2.compact
  - arg1.compact
  - ~result.strongly-2-homogeneous
- - ~arg2.connected
  - ~arg1.metrizable
  - arg2.metrizable
  - ~result.strongly-2-homogeneous
- - ~arg1.connected
  - ~arg2.metrizable
  - arg1.metrizable
  - ~result.strongly-2-homogeneous
- - ~arg2.connected
  - ~arg1.finite
  - arg2.finite
  - ~result.strongly-2-homogeneous
- - ~arg1.connected
  - ~arg2.finite
  - arg1.finite
  - ~result.strongly-2-homogeneous
- - ~arg2.connected
  - ~arg1.separable
  - arg2.separable
  - ~result.strongly-2-homogeneous
- - ~arg1.connected
  - ~arg2.separable
  - arg1.separable
  - ~result.strongly-2-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.sum_clopenHereditary_not_strongly_2_homogeneous
---
## Statement

Let $P$ be one of the properties [$T_1$](../properties/t1.md), [Hausdorff](../properties/t2.md), [compact](../properties/compact.md), [metrizable](../properties/metrizable.md), [finite](../properties/finite.md) and [separable](../properties/separable.md). Suppose that one of $X$, $Y$ is [connected](../properties/connected.md) and does not have $P$, while the other has $P$.

If $X$ and $Y$ are nonempty, $X \sqcup Y$ is [not strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

After relabelling if necessary, $Y$ is connected and lacks $P$, while $X$ has $P$. The property passes to clopen subspaces. In particular a countable dense set meets an open subspace in a dense set. For compactness use that the subspace is closed.

For a self-homeomorphism $h$ of the sum, the connected set $h(Y)$ lies in one summand. It cannot lie in $X$, since it would then be a clopen subspace of $X$ homeomorphic to $Y$. Hence $h(Y)\subseteq Y$, and applying this to $h^{-1}$ gives equality. Thus $h=f\sqcup g$ for self-homeomorphisms of the two summands.

For $x \in X$ and $y \in Y$, no homeomorphism carries the pair $(x, y)$ to $(y, x)$. $\blacksquare$
