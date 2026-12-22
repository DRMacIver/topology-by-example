---
value: false
status: lean
lean: TopologyByExample.PseudoArcSquares.Slit.not_weaklyLocallyCompactSpace
---
The point $a$ is not isolated in the nondegenerate
[connected](../pseudo-arc/connected.md) Hausdorff space $P$, since
otherwise $\{a\}$ would be clopen. Thus $P\setminus\{a\}$ is dense
in $P$, and $X$ is dense in $P^2$.

Suppose $K$ were a compact neighbourhood of $(a,a)$ in $X$. Choose
an open neighbourhood $V$ of $(a,a)$ in $P^2$ with $V\cap X\subseteq K$.
Then $K$ is closed in the Hausdorff space $P^2$ and $V\cap X$ is dense
in $V$, so $V\subseteq K$. The trace of $V$ on $P\times\{a\}$ would
then be the singleton $\{(a,a)\}$, making $a$ isolated in $P$.
$\blacksquare$
