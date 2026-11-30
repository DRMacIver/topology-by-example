---
value: false
status: lean
lean: TopologyByExample.InterlockingInterval.not_not_isMeagre_univ
---
We show that $X$ is the union of the countably many nowhere dense sets
$X \setminus S_n$, $n \ge 1$.

*They cover $X$.* Let $x \in X$ and let $n$ be an integer with
$n > x + \tfrac1x$. Then $x \notin (0, \tfrac1n)$, since $\tfrac1n < x$, and
$x \notin (n, n + 1)$, since $x < n$. So $x \in X \setminus S_n$.

*Each is nowhere dense.* The set $X \setminus S_n$ is closed. Let $V$ be a nonempty
open subset of it. Since
[every nonempty open set contains an interval $(0, \tfrac1m)$](results/open-sets-contain-initial-intervals.md),
$V$ contains $(0, \tfrac1m)$ for some $m \ge 1$. The point $\frac1{m + n + 2}$ of
$X$ then lies in $V$ and also in $(0, \tfrac1n) \subseteq S_n$, which is
impossible. So the closed set $X \setminus S_n$ has empty interior. $\blacksquare$
