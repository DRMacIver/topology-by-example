---
name: The homeomorphisms
order: 2
status: lean
lean: TopologyByExample.SharpGraphs.JoinedGraph.homeomorphisms
---
## Statement

Every homeomorphism $f$ of $X$ satisfies $f(o)=o$, $f(A_2)=A_2$ and $f(A_3)=A_3$. Conversely, for homeomorphisms $f_2$ of $A_2$ and $f_3$ of $A_3$ the common extension to $X$ that fixes $o$ is a homeomorphism.

## Proof

Put $T_q=A_q\cup\{o\}$ for $q\in\{2,3\}$. These sets are closed in $X$, and $T_2\cap T_3=\{o\}$. The space $A_q$ is [connected](../../../families/prime-graph-sums/results/homeomorphisms.md) with more than one point. Since $\varphi$ has
[infimum $0$](height.md) on $A_q$, the point $o$ belongs to the closure of $A_q$. So $T_q$ is connected.

*Every homeomorphism fixes $o$.* Suppose that $f(o)=a\in A_i$. The closed sets $f(T_2)$ and $f(T_3)$ cover $X$ and have only $a$ in common. By the theorem on
[cut points](../../../theorems/transversal-graph-no-cut-points.md), applied to $A_i$ and the sets $f(T_2)\cap A_i$ and $f(T_3)\cap A_i$, there is a $q$ with $f(T_q)\cap A_i=\{a\}$. Since $A_i$ is open in $X$, the set $\{a\}$ is open and closed in the
connected space $f(T_q)$. So $f(T_q)=\{a\}$. This is false, because $T_q$ has more than one point.

*The sets $A_q$ are preserved.* By the first part $f$ restricts to a homeomorphism of $A$. As $A_2$ and $A_3$ are connected and [not homeomorphic](../../../families/prime-graph-sums/results/homeomorphisms.md), the claim follows from the theorem on
[sums of nonhomeomorphic connected spaces](../../../theorems/sum-nonhomeomorphic-connected-pieces.md).

*Extensions.* The common extension $f$ is a bijection, and it is continuous at the points of the open set $A$. It is continuous at $o$ by the [property of $\varphi$](height.md) for $f_2$ and $f_3$. The same is true for the inverse. $\blacksquare$
