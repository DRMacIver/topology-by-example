---
name: Cyclic third homology obstructs a topological group in dimension forty-two
kind: general
status: lean
lean: TopologyByExample.CompactGroup.not_group_of_forty_two_chart
concerns:
  properties: [compact, t2, simply-connected, finite-dimensional, admits-topological-group-structure]
---
## Statement

Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[simply connected](../properties/simply-connected.md) space of
[finite covering dimension](../properties/finite-dimensional.md), locally
homeomorphic to $\mathbb R^{42}$. If $H_3(X;\mathbb Z)$ is cyclic, then $X$
[admits no topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Suppose $X$ carries such a group structure. Its charts give local path
connectivity, so it has a
[faithful finite-dimensional unitary representation](compact-group-faithful-unitary-representation.md).
As in the [third homology argument](simply-connected-group-third-homology.md),
compactness identifies it with a closed matrix group. Comparing exponential
coordinates with its given charts shows that the real Lie algebra
$\mathfrak g$ has dimension $42$. The same logarithm argument shows that
every continuous homomorphism to $\mathbb C^\times$ is trivial.

Since $H_3(X;\mathbb Z)$ is cyclic, the
[complexified Lie algebra is simple](compact-group-cyclic-third-homology.md).
Its complex dimension is $42$, since $\mathfrak g$ consists of
skew-Hermitian matrices and $i\mathfrak g$ of Hermitian matrices,
with only zero in common. This contradicts the
[root count for simple Lie algebras](simple-complex-lie-algebra-dimension-forty-two.md).
$\blacksquare$
