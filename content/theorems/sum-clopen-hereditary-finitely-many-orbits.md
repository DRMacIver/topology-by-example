---
name: Sums with a clopen-hereditary certificate and finitely many orbits
kind: transfer
operator: sum
clauses:
- - ~arg2.connected
  - ~arg1.t1
  - arg2.t1
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg2.connected
  - ~arg1.t1
  - arg2.t1
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.t1
  - arg1.t1
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.t1
  - arg1.t1
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg2.connected
  - ~arg1.t2
  - arg2.t2
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg2.connected
  - ~arg1.t2
  - arg2.t2
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.t2
  - arg1.t2
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.t2
  - arg1.t2
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg2.connected
  - ~arg1.compact
  - arg2.compact
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg2.connected
  - ~arg1.compact
  - arg2.compact
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.compact
  - arg1.compact
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.compact
  - arg1.compact
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg2.connected
  - ~arg1.metrizable
  - arg2.metrizable
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg2.connected
  - ~arg1.metrizable
  - arg2.metrizable
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.metrizable
  - arg1.metrizable
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.metrizable
  - arg1.metrizable
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg2.connected
  - ~arg1.finite
  - arg2.finite
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg2.connected
  - ~arg1.finite
  - arg2.finite
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.finite
  - arg1.finite
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.finite
  - arg1.finite
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg2.connected
  - ~arg1.separable
  - arg2.separable
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg2.connected
  - ~arg1.separable
  - arg2.separable
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.separable
  - arg1.separable
  - ~result.finitely-many-orbits
  - arg1.finitely-many-orbits
- - ~arg1.connected
  - ~arg2.separable
  - arg1.separable
  - ~result.finitely-many-orbits
  - arg2.finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.sum_clopenHereditary_finitely_many_orbits
---
## Statement

Let $P$ be one of the properties [$T_1$](../properties/t1.md), [Hausdorff](../properties/t2.md), [compact](../properties/compact.md), [metrizable](../properties/metrizable.md), [finite](../properties/finite.md) and [separable](../properties/separable.md). Suppose that one of $X$, $Y$ is [connected](../properties/connected.md) and does not have $P$, while the other has $P$.

If $X \sqcup Y$ has [finitely many orbits](../properties/finitely-many-orbits.md) under its homeomorphism group, so do $X$ and $Y$.

## Proof

After relabelling if necessary, $Y$ is connected and lacks $P$, while $X$ has $P$. The property passes to clopen subspaces. In particular a countable dense set meets an open subspace in a dense set. For compactness use that the subspace is closed.

For a self-homeomorphism $h$ of the sum, the connected set $h(Y)$ lies in one summand. It cannot lie in $X$, since it would then be a clopen subspace of $X$ homeomorphic to $Y$. Hence $h(Y)\subseteq Y$, and applying this to $h^{-1}$ gives equality. Thus $h=f\sqcup g$ for self-homeomorphisms of the two summands. Conversely every such pair gives a homeomorphism, with composition and inversion coordinatewise.

The orbits of $X \sqcup Y$ are the orbits of $X$ together with those of $Y$. $\blacksquare$
