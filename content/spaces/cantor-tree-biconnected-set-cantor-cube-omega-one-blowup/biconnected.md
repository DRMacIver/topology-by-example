---
value: true
status: lean
lean: TopologyByExample.LiphamGlued.CantorCubePlanar.biconnectedSpace
---
## Proof

The sets $\sigma_f(M)$, $f \in F$, are connected, they cover $X$, and all contain
$M \setminus \{p\}$. So $X$ is connected.

The fibre of $\pi$ over $p$ is $F$, which is [zero-dimensional](../cantor-cube-omega-one/zero-dimensional.md) and Hausdorff, hence totally disconnected, and every other fibre is a single point.
So if $C_1, C_2 \subseteq X$ are connected sets with at least two points, then $\pi(C_1)$ and
$\pi(C_2)$ are connected sets with at least two points. These [meet in $D$](../cantor-tree-biconnected-set/biconnected.md), and only one
point of $X$ lies over each point of $D$. Hence $C_1$ and $C_2$ have a common point in
$D \subseteq M \setminus \{p\}$, and $X$ is biconnected. $\blacksquare$
