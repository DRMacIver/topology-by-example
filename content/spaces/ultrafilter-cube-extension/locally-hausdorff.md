---
value: true
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.locallyHausdorffSpace
---
*Points of $Y$.* The open set $Y$ is a neighbourhood of each of its points, and as a subspace of
$X$ it is the Cantor cube, which is Hausdorff.

*The added points.* Fix $p\in P$ and let $N=\{a_p\}\cup(Y\setminus K_p)$. It is open in $X$: it is
the basic neighbourhood of $a_p$ with $V=Y$. We show that two distinct points of $N$ have disjoint
open neighbourhoods in $X$, and in particular in $N$.

Two points $y,y'\in Y\setminus K_p$ are separated by disjoint open subsets of the Hausdorff space
$Y$, which are open in $X$. Now let $y\in Y\setminus K_p$. The face $K_p$ is closed in the compact
space $Y$, so it is compact, and $y\notin K_p$. There are disjoint open sets $W\ni y$ and
$V\supseteq K_p$ of $Y$. Then $W$ and $\{a_p\}\cup(V\setminus K_p)$ are disjoint open sets of $X$
containing $y$ and $a_p$. Hence $N$ is Hausdorff. $\blacksquare$
