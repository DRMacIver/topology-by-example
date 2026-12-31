---
name: An infinite-order third homology class in a simply connected compact group
kind: general
status: lean
lean: TopologyByExample.CompactGroup.third_contains_int_of_chart
concerns:
  properties: [compact, t2, simply-connected, finite-dimensional, admits-topological-group-structure]
---
## Statement

Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[simply connected](../properties/simply-connected.md) space of
[finite covering dimension](../properties/finite-dimensional.md) with charts
in a fixed positive-dimensional finite-dimensional real normed space.
If $X$ [admits a topological group structure](../properties/admits-topological-group-structure.md),
then there is an injective homomorphism $\mathbb Z\to H_3(X;\mathbb Z)$.

## Proof

Write $G$ for this topological group. The charts make $G$ locally path
connected. Thus $G$ has a
[faithful finite-dimensional unitary representation](compact-group-faithful-unitary-representation.md).
Identify it with the resulting closed matrix group by compactness.
By the closed subgroup theorem the exponential of its real Lie algebra
$\mathfrak g$ gives local coordinates near the identity. Comparing with
the given charts by invariance of dimension shows $\dim\mathfrak g>0$.

Each continuous homomorphism $\chi:G\to\mathbb C^\times$ lifts through
the exponential to a continuous logarithm $f:G\to\mathbb C$ with $f(1)=0$,
by simple connectivity and local path connectivity. The function
$f(xy)-f(x)-f(y)$ takes values in the discrete group $2\pi i\mathbb Z$
on the connected space $G^2$. It vanishes at $(1,1)$, so $f$ is additive.
Compactness bounds $f(x^m)=m f(x)$ for $m\ge1$, forcing $f=0$.

The complexification $L=\mathfrak g+i\mathfrak g$ therefore has
[zero centre](compact-matrix-group-trivial-characters.md).
Apply [detection by third homology](compact-matrix-group-ideal-third-homology.md)
to the nonzero ideal $L$ itself. The resulting map
$\mathrm{SU}(2)\to G$ induces an injection in degree three since its
composite with the conjugation representation does. The domain is a
[three-sphere](special-unitary-block-third-homology.md), whose third integral
homology is $\mathbb Z$. $\blacksquare$
