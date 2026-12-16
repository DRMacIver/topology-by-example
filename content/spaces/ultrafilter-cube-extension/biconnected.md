---
value: true
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.biconnectedSpace
---
First consider a nonempty basic cylinder $B$ in $Y$. Only finitely many
coordinates $(S,q)$ are prescribed in $B$. For every $p$ outside the
union of these finitely many small sets $S$, the face $K_p$ meets $B$.
Moreover $a_p\in\overline B$. Indeed, given an open $V$ containing
$K_p$, take a smaller basic cylinder in $V\cap B$ about a point of
$K_p\cap B$. Change a coordinate $(\{p\},q)$ outside its finite support
to get a point of $B\cap(V\setminus K_p)$.

This also shows that $Y$ is dense, by taking $B=Y$. Thus every nonempty
open set contains a basic cylinder, and the closure of the open set
contains $a_p$ for a large set of labels $p$. Two nonempty clopen sets
must therefore meet, proving connectedness.

Now suppose a connected subset $C$ contains $a_p$ for just a small set
$S$ of labels. On $Y\cup\{a_p:p\in S\}$, the coordinate $(S,q)$ extends
continuously to the value $\mathbf 1_{\{p\}}(q)$ at $a_p$, since it is
constant on $K_p$ for $p\in S$. These coordinates distinguish the added
points from one another, so $C$ contains at most one of them. If it
contains $a_p$, the same argument applied to every coordinate fixed on
$K_p$ gives $C\subseteq K_p\cup\{a_p\}$. Here $\{a_p\}$ is clopen,
forcing $C=\{a_p\}$. If $C$ contains no added point, it lies in the
totally disconnected cube.

Consequently each connected set with at least two points contains
$a_p$ for a large set of labels. Any two such sets meet, ruling out
a partition into two nondegenerate connected sets. $\blacksquare$
