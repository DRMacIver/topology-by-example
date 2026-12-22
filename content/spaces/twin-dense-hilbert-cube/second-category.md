---
value: false
status: lean
lean: TopologyByExample.TwinCube.isMeagre_univ
lean_proof: "fun h => h TopologyByExample.TwinCube.isMeagre_univ"
---
The set $R$ is closed, and every nonempty open set meets $D_0\cup D_1$, so $R$ is nowhere dense.
For $i\in\{0,1\}$ and $n\in\mathbb N$ let $F_{i,n}$ be the set of $x\in C$ with $x_k=i$ for all $k\geq n$. It is closed in
$C$. Every nonempty open set contains $U\cap D_j$ for some nonempty open $U\subseteq C$ and some $j$. Every finite sequence
extends to an element of $D_j$ whose term at some index $k\geq n$ is not $i$, so $U\cap D_j\not\subseteq F_{i,n}$. Thus
$F_{i,n}$ is nowhere dense. The space is the union of $R$ and the countably many sets $F_{i,n}$. $\blacksquare$
