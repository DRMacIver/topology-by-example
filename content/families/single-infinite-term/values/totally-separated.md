---
property: totally-separated
value: true
status: lean
lean: TopologyByExample.HiddenValues.Single.totallySeparatedSpace
---
The space $Y$ is a [locally compact](../../../spaces/franklin-rajagopalan-space/results/locally-compact.md) [Hausdorff](../../../spaces/franklin-rajagopalan-space/t2.md) space and [totally separated](../../../spaces/franklin-rajagopalan-space/totally-separated.md). So $Y$ [is zero-dimensional](../../../theorems/t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md), and the compact open sets form a base of $Y$. Let $a,b\in Y^*$ be different, and let $a\ne\infty$. There is a compact open set $V\subseteq Y$ with $a\in V$ and $b\notin V$. It is open and closed in $Y^*$. So $Y^*$ is totally separated.

Let $x,y\in X$ be different, and let $x_k\ne y_k$. There is an open and closed set $V\subseteq Y^*$ with $x_k\in V$ and $y_k\notin V$. The set of all $z\in X$ with $z_k\in V$ is open and closed in $X$, and hence in the finer layered topology. It contains $x$ but not $y$. $\blacksquare$
