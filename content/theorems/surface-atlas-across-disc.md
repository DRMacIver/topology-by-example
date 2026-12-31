---
name: Extending a surface atlas across a disc
kind: general
concerns: {properties: [compact, t2, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Surface.Smoothed.closed_disc
---
## Statement

Let $K$ be a [compact](../properties/compact.md) subset of a
[Hausdorff](../properties/t2.md) space $X$. Suppose some
neighbourhood of $K$ has an atlas of plane charts with $C^2$
changes of coordinates. Let $e\colon\mathbb C\to X$ be an open
embedding, and write $B$ for the open unit disc.

Then some neighbourhood of $K\cup e(\overline B)$ has an atlas
of plane charts with $C^2$ changes of coordinates.

## Proof

First [adjoin an arc](surface-atlas-along-an-arc.md) twice, once
for each of the two closed semicircles of $e(S^1)$. This gives
an atlas on a neighbourhood $U$ of $K\cup e(S^1)$. Pull the
atlas back along $e$ to $D=e^{-1}(U)$.

There is a [smooth level circle](surface-level-circle.md)
$W=\varphi(S^1)$ in $D$, where $\varphi$ is a plane homeomorphism
and $\varphi(B)$ contains all of $\overline B\setminus D$.
[Fill the circle by a chart](surface-fill-level-circle.md) on a
neighbourhood of $\varphi(\overline B)$, compatible with the
pulled-back atlas outside this closed disc.

Transport this chart back by $e$. Restrict the old atlas to the
complement of $e(\varphi(\overline B))$, which is open since the
removed set is compact. The new chart is compatible on every
overlap and covers the whole removed set. Together the charts
therefore cover $K\cup e(\overline B)$. $\blacksquare$
