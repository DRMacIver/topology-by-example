---
name: Sums with a clopen-hereditary certificate and compact-open topological homeomorphism group
kind: transfer
operator: sum
clauses:
- - ~arg2.connected
  - ~arg1.t1
  - arg2.t1
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg1.connected
  - ~arg2.t1
  - arg1.t1
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg2.connected
  - ~arg1.t2
  - arg2.t2
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg1.connected
  - ~arg2.t2
  - arg1.t2
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg2.connected
  - ~arg1.compact
  - arg2.compact
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg1.connected
  - ~arg2.compact
  - arg1.compact
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg2.connected
  - ~arg1.metrizable
  - arg2.metrizable
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg1.connected
  - ~arg2.metrizable
  - arg1.metrizable
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg2.connected
  - ~arg1.finite
  - arg2.finite
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg1.connected
  - ~arg2.finite
  - arg1.finite
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg2.connected
  - ~arg1.separable
  - arg2.separable
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
- - ~arg1.connected
  - ~arg2.separable
  - arg1.separable
  - ~arg1.compact-open-homeo-group
  - ~arg2.compact-open-homeo-group
  - result.compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.sum_clopenHereditary_compact_open_homeo_group
---
## Statement

Let $P$ be one of the properties [$T_1$](../properties/t1.md), [Hausdorff](../properties/t2.md), [compact](../properties/compact.md), [metrizable](../properties/metrizable.md), [finite](../properties/finite.md) and [separable](../properties/separable.md). Suppose that one of $X$, $Y$ is [connected](../properties/connected.md) and does not have $P$, while the other has $P$.

Then the homeomorphism group of $X \sqcup Y$ is a [topological group in the compact-open topology](../properties/compact-open-homeo-group.md) if those of $X$ and $Y$ are.

## Proof

After relabelling if necessary, $Y$ is connected and lacks $P$, while $X$ has $P$. The property passes to clopen subspaces. In particular a countable dense set meets an open subspace in a dense set. For compactness use that the subspace is closed.

For a self-homeomorphism $h$ of the sum, the connected set $h(Y)$ lies in one summand. It cannot lie in $X$, since it would then be a clopen subspace of $X$ homeomorphic to $Y$. Hence $h(Y)\subseteq Y$, and applying this to $h^{-1}$ gives equality. Thus $h=f\sqcup g$ for self-homeomorphisms of the two summands. Conversely every such pair gives a homeomorphism, with composition and inversion coordinatewise.

The compact-open topology is the product topology under this identification. Indeed, for compact $K$ and open $U$, the condition $h(K)\subseteq U$ amounts to $f(K\cap X)\subseteq U\cap X$ and $g(K\cap Y)\subseteq U\cap Y$. The traces of $K$ are compact since the summands are closed. Conversely every subbasic condition on one coordinate is obtained by taking $K$ and $U$ in that open summand. Both group operations are therefore continuous by continuity in each factor. $\blacksquare$
