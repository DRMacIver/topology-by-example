---
value: true
status: lean
lean: TopologyByExample.HofmannLawsonSpace.coherent_duplicate
---
Write a point of the [Hofmann–Lawson space](../hofmann-lawson-space/index.md) $X$ as $z=(a,y)$. Say that $z$ lies *above*
$w$ if every open set containing $w$ contains $z$. This holds if and only if $z$ and $w$ have the same first coordinate
and the second coordinate of $z$ is at most that of $w$.

*Limits.* Two limits of one ultrafilter on $X$ have the same first coordinate, since the first coordinate is a
continuous map to the Hausdorff space $[0,1]$. So one of them lies above the other.

*Intersections.* Let $K$ and $L$ be compact saturated subsets of the duplicate, and let $\mathcal U$ be an ultrafilter
containing $K\cap L$. If $\mathcal U$ contains the singleton of an isolated point, that point belongs to $K\cap L$ and
$\mathcal U$ converges to it. Otherwise $\mathcal U$ converges to some $(z,0)\in K$ and to some $(w,0)\in L$, by
compactness. The projection of $\mathcal U$ to $X$ converges to $z$ and to $w$. By symmetry we may assume that $z$ lies
above $w$. Then every open set containing $(w,0)$ contains $(z,0)$, so $(z,0)$ belongs to the saturated set $L$.
Thus $\mathcal U$ converges to a point of $K\cap L$. Hence $K\cap L$ is compact. $\blacksquare$
