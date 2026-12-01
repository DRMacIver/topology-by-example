---
name: A countable shrinking cover on a clopen subset
kind: general
concerns: {properties: [paracompact]}
status: lean
lean: TopologyByExample.clopen_countable_shrinking_refinement
---
## Statement

Let $C$ be a clopen subset of a topological space. Suppose $A_n$ and $B_n$ are open sets, $C\subseteq\bigcup_n A_n$, and $\overline{A_n}\subseteq B_n$ for every $n$. There are open sets $V_n\subseteq C\cap B_n$ whose union is $C$ and which form a locally finite family in the whole space.

## Proof

Set
$$V_n=C\cap\left(B_n\setminus\bigcup_{k<n}\overline{A_k}\right).$$
These sets are open. For $x\in C$, take the least $n$ with $x\in\overline{A_n}$. Then $x\in V_n$, proving coverage. If $x\in A_m$, the neighbourhood $A_m$ misses every $V_n$ with $n>m$. At a point outside $C$, its open complement misses all the $V_n$. Thus the family is locally finite.
