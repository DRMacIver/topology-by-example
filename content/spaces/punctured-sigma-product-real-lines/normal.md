---
value: false
status: lean
lean: TopologyByExample.MarkedSupports.not_normal
---
For $A\subseteq\mathbb R$ let $F_A$ consist of the vectors supported
in $A$. This is a closed set, defined by the vanishing of all
coordinates outside $A$. Take $A=\mathbb N$ and $B=\mathbb R\setminus A$.
Then $F_A$ and $F_B$ are disjoint, since the origin is missing.

Let $U,V$ be open sets containing $F_A,F_B$ respectively. Write $e_t$
for the indicator of $\{t\}$. For each $a\in A$ choose a finite set
$S_a$ of coordinates such that every vector agreeing with $e_a$ on
$S_a$ lies in $U$. Their union is countable, so choose $b\in B$
outside it. Choose a finite set $T$ of coordinates such that agreement
with $e_b$ on $T$ ensures membership in $V$.

Pick $a\in A\setminus T$. Then $e_a+e_b$ agrees with $e_a$ on $S_a$
and with $e_b$ on $T$, so belongs to both $U$ and $V$. $\blacksquare$
