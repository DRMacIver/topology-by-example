---
name: Neighbourhoods of apexes
order: 3
status: lean
lean: TopologyByExample.SequentialBridgeTree.exists_child_mem_nhds_apex
---
## Statement

Every neighbourhood of an apex contains a child of every vertex.

## Proof

Let $N$ be a neighbourhood of the apex $a_i$, let $U\subseteq N$ be an open set
containing $a_i$, and let $w$ be a vertex. Choose distinct indices
$j_0,j_1,\dots$ in $I$. Let $x_n\in P$ agree with $e_i$ except that
$x_n(\{j_n\})=x_n(I\setminus\{j_n\})=1$. Then $x_n\in B$. For a fixed coordinate
$A$ the value $x_n(A)$ differs from $e_i(A)$ only if $A=\{j_n\}$ or
$A=I\setminus\{j_n\}$, which happens for at most two values of $n$. Hence
$x_n\to e_i$ in $P$. Since $r_w(e_i)=a_i\in U$, the definition of the topology
gives $r_w(x_n)\in U$ for all large $n$, and each $r_w(x_n)$ is a child of $w$.
So $N$ contains a child of $w$. $\blacksquare$
