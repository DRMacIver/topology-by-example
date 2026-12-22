---
value: true
status: lean
lean: TopologyByExample.TwoEndedSpines.pseudonormal
---
Let $S,T$ be disjoint closed sets with $S$ countable. A closed
set meeting $P$ must contain all of it, and similarly for each
fibre. Thus $S$ consists only of private ends. Put
$A=\{x:e_x\in S\}$.

For each $x\in A$ take $N_x$ such that $L_{x,n}$ misses $T$
whenever $n\le N_x$, using openness of the complement of $T$.
Take the union over $x\in A$ of
$$
\{e_x\}\ \cup\ \bigcup_{n<N_x} L_{x,n}\
  \cup\ (L_{x,N_x}\setminus F_{x,N_x,0}).
$$
This is an open neighbourhood of $S$. Omitting the distinguished
fibre of the last layer allows the whole next layer to be omitted.
An open neighbourhood of $T$ disjoint from this union consists
of $P$, all spines with $x\notin A$, and the layers $L_{x,n}$
with $x\in A$ and $n>N_x$. $\blacksquare$
