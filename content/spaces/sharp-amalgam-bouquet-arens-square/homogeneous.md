---
value: false
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamArens.not_homogeneousSpace
---
A point $\iota_b(y)$ with $y \notin P$ has the metrizable open neighbourhood $\iota_b(Y \setminus
P)$. Let $b_0$ be a point of $B$ on the middle line $x = \tfrac12$ of the Arens square. If $N$ were
a metrizable open neighbourhood of $b_0$ in $X$, then $N \cap B$ would be a metrizable open
neighbourhood of $b_0$ in $B$. No such neighbourhood exists, because no open neighbourhood $V$ of
$b_0$ in $B$ is even regular. Indeed, $V$ contains a strip $U_\varepsilon(b_0)$, and so two points
of $S$ in that strip, one on each side of the line, at a common height within $\varepsilon/2$ of
that of $b_0$. As [for the whole space](../arens-square/results/closures-meet.md), any
neighbourhoods of these two points have closures sharing points of the line within $\varepsilon/2$
of their height, and these points lie in $V$. A regular Hausdorff space has no such pair of points,
since [T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md). So no homeomorphism of $X$ takes $\iota_b(y)$ to $b_0$.
$\blacksquare$
