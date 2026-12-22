---
name: Fixed points from a generic point and a cut in dimension at most one
kind: implication
hypotheses: [artinian, t0, compact, has-generic-point, has-cut-point, dim-at-most-one]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.ArtinianSpace.fixed_of_generic_cut
---
## Statement

Let $X$ be a compact [Artinian](../properties/artinian.md) T₀ space
with a [generic point](../properties/has-generic-point.md) and a
[cut point](../properties/has-cut-point.md).
If $X$ has [dimension at most one](../properties/dim-at-most-one.md),
then every continuous self-map of $X$ has a fixed point.

## Proof

The generic point $p$ is the only possible cut point, since any
subspace containing $p$ is connected. Write $x\le y$ when
$y\in\overline{\{x\}}$. A continuous map $f$ preserves this order.

Suppose $f(p)\ne p$. The connected closed set
$D=\overline{\{f(p)\}}$ misses $p$ and contains $f[X]$.
For some $t\ne p$ the closure of $t$ misses $D$. Otherwise the
closures of all points other than $p$ would be connected subsets
of $X\setminus\{p\}$ meeting $D$, making that space connected.

Choose a [closed point](compact-t0-nonempty-implies-has-closed-point.md)
$y$ of the compact subspace $D$. It is closed in $X$.
If $f(y)\not\le y$, the three sets
$$
\{y\},\qquad \overline{\{f(y)\}},\qquad \overline{\{t\}}
$$
are pairwise disjoint, closed and nonempty. All meet the closure
of $p$, contradicting the
[dimension bound](dimension-closed-point-closure-bound.md).
Thus $f(y)\le y$. The iterates of $y$ form a decreasing sequence,
which [stabilises](artinian-well-quasi-order.md) at a fixed point.
$\blacksquare$
