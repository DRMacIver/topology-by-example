---
value: false
status: lean
lean: TopologyByExample.PixleyRoyLine.isMeagre_univ
lean_proof: "fun h => h TopologyByExample.PixleyRoyLine.isMeagre_univ"
---
For $n\in\mathbb N$ let $A_n$ be the set of points with at most $n$ elements. If $G\notin A_n$, then $[G,\mathbb R]$ is
disjoint from $A_n$, so $A_n$ is closed. Let $F$ be a point and let $V\subseteq\mathbb R$ be an open set with $F\subseteq V$. Since $F$ is not empty, $V$ is infinite,
so $[F,V]$ has an element with more than $n$ elements. Hence the closed set $A_n$ has empty interior, so it is nowhere dense. The space is the union of the
sets $A_n$. $\blacksquare$
