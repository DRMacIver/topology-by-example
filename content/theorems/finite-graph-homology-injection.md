---
name: Injective maps of finite connected graphs induce injections on homology
kind: general
concerns: {properties: [cw-complex, compact, connected, weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set]}
status: lean
lean: TopologyByExample.GraphRecognition.graph_homology
---
## Statement

Let $G$ be a nonempty finite connected graph and $e:G\to X$ a
continuous injection. Suppose either that $X$ is
[weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md), or that it has
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
For every commutative ring $R$ and $n\geq 0$ the induced map on singular
homology
$$
e_*:H_n(G;R)\longrightarrow H_n(X;R)
$$
is injective.

## Proof

Suppose $e_*v=0$. In the weak Hausdorff case this vanishing already
holds in a [closed compact Hausdorff subspace](compact-homology-support.md)
$K$ containing $e(G)$. This subspace has dimension at most one.

In the other case choose a cycle representing $v$ and a chain bounding
its image. Take the disjoint union of $G$ and a copy of the standard
simplex for each term of the bounding chain. This is compact Hausdorff
and first countable, since $G$ is [metrizable](cw-complex-compact-implies-metrizable.md).
[Factor the map to $X$](unique-limits-dispersion-factor.md) through a
compact Hausdorff space $K$ of dimension at most one mapping injectively
into $X$. The boundary equation holds in $K$ because composition with
an injection preserves the distinction between any two singular simplices.

In both cases we have a continuous injection $i:G\to K$ with $i_*v=0$.
A [left inverse up to homotopy](finite-graph-homotopy-retract.md)
induces a left inverse to $i_*$, so $v=0$. $\blacksquare$
