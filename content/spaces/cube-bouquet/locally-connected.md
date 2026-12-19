---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses.BouquetOfCubes.locallyConnectedSpace
---
Let $x \in X$ and let $U$ be a neighbourhood of $x$ in $X$. It contains $X \cap W$ for a basic open set
$W = \{y : |y_k - x_k| < r \text{ for } k \in F\}$, with $F$ finite and $r > 0$. If $x = 0$, then $X
\cap W$ is star-shaped about $0$: for $y \in X \cap W$ and $t \in [0,1]$ the point $ty$ again lies in
$X \cap W$. So $X \cap W$ is a connected open neighbourhood of $x$ inside $U$. If $x \ne 0$, choose a
coordinate $k_0$ with $x_{k_0} > 0$, let $C_n$ be the cube containing $x$, and let $V$ be the set of
points $y \in X \cap W$ with $y_{k_0} > 0$. It is open in $X$ and contains $x$. Every point of $V$
lies in $C_n$, because $k_0 \in B_n$. For $y \in V$ the segment from $x$ to $y$ lies in the convex sets
$C_n$ and $W$, and its points have positive coordinate $k_0$, so it lies in $V$. Hence $V$ is a connected
open neighbourhood of $x$ inside $U$. $\blacksquare$
