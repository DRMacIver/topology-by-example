---
value: true
status: lean
lean: TopologyByExample.FilteredTranslates.one
---
Suppose $U$ has relatively open trace on every compact subspace.
Every sequence converging in $X$ to a point of $U$ is eventually in
$U$, by taking the compact subspace of its terms and its limit.
Since ordinary convergence implies convergence in $X$, the first
countability of the usual real line gives ordinary openness of $U$.
Applying the same sequence test to $x+n$ gives the first
[extra condition for openness](index.md).

If $x\in U$, the set $D\cup\{x\}$ is compact since $n\to 0$ and
$0\in D$. Relative openness gives an open neighbourhood of $x$ in
$X$ whose trace on $D$ lies in $U$. Thus $U\cap D\in\mathcal U$,
so $U$ is open in $X$. $\blacksquare$
