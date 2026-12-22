---
value: false
status: lean
lean: TopologyByExample.OneDenseCantor.isMeagre_univ
lean_proof: "fun h => h TopologyByExample.OneDenseCantor.isMeagre_univ"
---
The set $R$ is closed, and every nonempty open set meets $D$, so $R$ is nowhere dense.
For $n\in\mathbb N$ let $F_n$ be the set of $x\in C$ with $x_k=1$ for all $k\geq n$. It is closed in $C$. Every
nonempty open set contains $U\cap D$ for some nonempty open $U\subseteq C$. Every finite sequence extends to an
element of $D$ whose term at some index $k\geq n$ is not $1$, so $U\cap D\not\subseteq F_n$. Thus $F_n$
is nowhere dense. The space is the union of $R$ and the sets $F_n$. $\blacksquare$
