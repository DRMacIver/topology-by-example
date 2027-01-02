---
name: 'Two open sets controlling the homotopy classes of paths'
kind: general
concerns:
  properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, local-path-homotopy, finitely-generated-homology]
status: lean
lean: TopologyByExample.CurveRank.Reduction.cover
---
## Statement

Suppose a finer topology on $X$, possibly the same topology, has
exactly the same convergent sequences with the same limits. Denote this
space by $Z$. Let $r:Z\to Y$ be a
[homotopy equivalence](../glossary/homotopy-and-retract.md) whose
fibres are closed in $X$, and suppose one of the following holds.

* $Y$ is [weak Hausdorff](../properties/weak-hausdorff.md) of [dimension at most one](../properties/dim-at-most-one.md).
* $Y$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $H_1(X;R)$ is finitely generated over some nonzero commutative
ring $R$, there are two open sets covering $X$ such that any two paths
in the same set with matching endpoints are homotopic relative to
those endpoints in $X$. In particular $X$ has
[local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

By [invariance under preservation of sequences](sequential-equivalence-singular-homology.md)
and homotopy invariance, $H_1(Y;R)$ is finitely generated. Choose a
[finite set meeting all circle images](curve-finite-transversal.md)
in $Y$. Choose another such set avoiding the first. The complements
of their inverse images under $r$ are open in $X$ and cover $X$.

Let $p$ be a loop in either open set. Since the interval is metrizable,
$p$ is continuous as a map into $Z$. The image of $r p$ contains
no continuous injective image of the circle. To contract $r p$,
[factor it](curve-compact-factor.md) through a compact Hausdorff space
mapping continuously and injectively into $Y$. Its lift is a loop
whose image is a path connected compact Hausdorff space containing no
circle. That image is [weakly contractible](no-circle-weak-contraction.md),
so the lifted loop contracts with its basepoint fixed.

Thus $r p$ represents the identity in the fundamental group of $Y$.
The map induced by $r$ is injective, so $p$ contracts in $Z$ and
hence in $X$. Applying this to one path followed by the reverse of
the other proves the assertion. $\blacksquare$
