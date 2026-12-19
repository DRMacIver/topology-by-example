---
name: Sums with a clopen-hereditary certificate and countable dense homogeneity
kind: transfer
operator: sum
clauses:
- - ~arg2.connected
  - ~arg1.t1
  - arg2.t1
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg2.connected
  - ~arg1.t1
  - arg2.t1
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg2.t1
  - arg1.t1
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg2.t1
  - arg1.t1
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg2.connected
  - ~arg1.t2
  - arg2.t2
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg2.connected
  - ~arg1.t2
  - arg2.t2
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg2.t2
  - arg1.t2
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg2.t2
  - arg1.t2
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg2.connected
  - ~arg1.compact
  - arg2.compact
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg2.connected
  - ~arg1.compact
  - arg2.compact
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg2.compact
  - arg1.compact
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg2.compact
  - arg1.compact
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg2.connected
  - ~arg1.metrizable
  - arg2.metrizable
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg2.connected
  - ~arg1.metrizable
  - arg2.metrizable
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg2.metrizable
  - arg1.metrizable
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg2.metrizable
  - arg1.metrizable
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg2.connected
  - ~arg1.finite
  - arg2.finite
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg2.connected
  - ~arg1.finite
  - arg2.finite
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg2.finite
  - arg1.finite
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg1.countable-dense-homogeneous
- - ~arg1.connected
  - ~arg2.finite
  - arg1.finite
  - ~arg1.separable
  - ~arg2.separable
  - ~result.countable-dense-homogeneous
  - arg2.countable-dense-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.sum_clopenHereditary_countable_dense_homogeneous
---
## Statement

Let $P$ be one of the properties [$T_1$](../properties/t1.md), [Hausdorff](../properties/t2.md), [compact](../properties/compact.md), [metrizable](../properties/metrizable.md) and [finite](../properties/finite.md). Suppose that one of $X$, $Y$ is [connected](../properties/connected.md) and does not have $P$, while the other has $P$.

If $X$ and $Y$ are [separable](../properties/separable.md) and $X \sqcup Y$ is [countable dense homogeneous](../properties/countable-dense-homogeneous.md), so are $X$ and $Y$.

## Proof

After relabelling if necessary, $Y$ is connected and lacks $P$, while $X$ has $P$. The property passes to clopen subspaces. For compactness use that the subspace is closed.

For a self-homeomorphism $h$ of the sum, the connected set $h(Y)$ lies in one summand. It cannot lie in $X$, since it would then be a clopen subspace of $X$ homeomorphic to $Y$. Hence $h(Y)\subseteq Y$, and applying this to $h^{-1}$ gives equality. Thus $h=f\sqcup g$ for self-homeomorphisms of the two summands.

Let $D_1, D_2$ be countable dense subsets of $X$ and $E$ one of $Y$. Then $D_1 \cup E$ and $D_2 \cup E$ are countable and dense in $X \sqcup Y$, so some homeomorphism $f \sqcup g$ carries the first onto the second, and then $f(D_1) = D_2$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
