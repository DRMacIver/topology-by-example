---
value: true
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamSorgenfrey.biconnectedSpace
---
## Proof

The Sorgenfrey line $B$ is [zero-dimensional](../sorgenfrey-line/zero-dimensional.md) and Hausdorff, hence totally disconnected. The space $X$ is connected, as it is the union of the connected sets $c_b(Y)$, all of which contain $D$.

The fibres of $\pi$ are totally disconnected: the fibre over $p_0$ is $B$, the fibre over $d\in D$ is $\{d\}$, and the fibre over $y\in Y\setminus P$ is discrete, because the sets $c_b(Y\setminus P)$ are open and pairwise disjoint. So if $C\subseteq X$ is connected with at least two points, then $\pi(C)$ is connected with at least two points. Any two such subsets of $Y$ [meet in a point of $D$](../cantor-tree-metric-amalgam/biconnected.md), and the fibre over that point is a single point. Hence any two connected subsets of $X$ with at least two points each intersect, and $X$ is not the union of two disjoint ones. $\blacksquare$
