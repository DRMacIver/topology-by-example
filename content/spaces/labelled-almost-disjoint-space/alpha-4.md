---
value: true
status: lean
lean: TopologyByExample.Alpha.Slice.four
---
Only $0$ can be the limit of an infinite set. Let $S_i$, for
$i\in\mathbb N$, be infinite sets converging to $0$, and put
$X=\bigcup_i S_i$. Each $S_i$ has
[finite intersection with every member of $\mathcal A$](results/convergence.md).

*If only finitely many members of $\mathcal A$ meet $X$ infinitely*,
remove them from $X$. The remainder still meets each $S_i$ infinitely
and converges to $0$.

*Otherwise* take distinct $A_n\in\mathcal A$ meeting $X$ infinitely.
Put
$$
W=\bigcup_n\left((A_n\cap X)\setminus\bigcup_{i\le n}S_i\right).
$$
Each term is infinite, so $W$ is positive. But $W\cap S_i$ is finite
for each $i$, since only the first $i$ terms can contribute to this
intersection. By the [labelling property](index.md) some
$B\in\mathcal B$ meets $W$ infinitely. The set $B\cap W$ is contained
in $X$ and converges to $0$ by almost disjointness. Since it meets
each $S_i$ in a finite set, it must meet infinitely many of them.
$\blacksquare$
