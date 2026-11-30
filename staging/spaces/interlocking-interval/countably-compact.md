---
value: false
status: lean
lean: TopologyByExample.InterlockingInterval.not_countablyCompactSpace
---
We show that the countable open cover $\{S_n : n \ge 1\}$ of $X$ has no finite
subcover.

*The sets $S_n$ cover $X$.* A point $x < 1$ lies in $S_1 = (0, 1) \cup (1, 2)$. A
point $x > 1$ is not an integer, so it lies in $(n, n + 1)$ for $n = \lfloor x \rfloor
\ge 1$, and hence in $S_n$.

*No finite subfamily covers $X$.* Let $F$ be a finite set of positive integers and
let $M$ be an integer greater than every member of $F$ and with $M \ge 2$. The point
$x = M + \tfrac12$ is not in $S_n$ for $n \in F$: it is not in $(0, \tfrac1n)$,
since $x > 1 \ge \tfrac1n$, and it is not in $(n, n + 1)$, since $n + 1 \le M < x$.
$\blacksquare$
