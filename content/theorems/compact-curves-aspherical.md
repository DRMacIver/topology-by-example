---
name: Asphericity from compact supports and closed specialisations
kind: general
concerns:
  properties: [collectionwise-hausdorff, pseudonormal, dim-at-most-one, has-countable-dispersion-set, aspherical]
status: lean
lean: TopologyByExample.CompactCurveTests.aspherical
---
## Statement

Let $X$ be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
or [pseudonormal](../properties/pseudonormal.md). Suppose every point
specialises to a closed point and $X$ either has
[dimension at most one](../properties/dim-at-most-one.md) or admits a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

Let $f:A\to X$ be continuous with $A$ compact and first countable.
The closure $K$ of $f(A)$ is
[compact](compact-closures-of-sequential-images.md). Indeed, either
separation hypothesis separates any closed point from a closed discrete
set missing it. For collectionwise Hausdorffness, expand the set with
the extra point adjoined. For pseudonormality, use countability of the
singleton.

Every point of $K$ specialises to a closed point in $K$, since $K$ is
closed. Distinct closed points have disjoint neighbourhoods, so this
choice is unique. It defines a retraction $r$ onto the Hausdorff
subspace $P$ of closed points. To see continuity, let $U$ be open in
$K$ with $r(x)\in U$. For each $y\in K\setminus U$, separate $r(x)$
and $r(y)$ by disjoint open sets. The latter set also contains $y$.
Finitely many such neighbourhoods cover $K\setminus U$. Intersect
their counterparts to get an open neighbourhood $V$ of $r(x)$, hence
of $x$, with $\overline V\subseteq U$. Thus $r(V)\subseteq U$, as
required. The retraction is a homotopy equivalence. Keep each point
fixed until the final instant, then send it to its closed specialisation.
This is continuous because $r$ is continuous and every open neighbourhood
of $r(y)$ contains $y$.

If $\dim X\le 1$, the closed subspace $K$ inherits this bound, as does
its [retract](retract-covering-dimension.md) $P$. In the other case
a countable dispersion set restricts to one in $P$. Since $P$ is
compact Hausdorff, this again gives
[dimension at most one](sigma-compact-regular-t1-cds-implies-dim-at-most-one.md).

Apply this to a based map from a sphere of dimension at least two.
The [higher homotopy groups of $P$ vanish](weak-hausdorff-dimension-one-aspherical.md),
so those of $K$ vanish as well. A based contraction in $K$ is also a
based contraction in $X$. $\blacksquare$
