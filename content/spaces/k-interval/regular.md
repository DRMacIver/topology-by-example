---
value: false
status: lean
lean: TopologyByExample.KInterval.not_regularSpace
---
The set $K$ is closed in $I_K$ and $0 \notin K$. Let $W$ and $V$ be open sets of $I_K$ with $K \subseteq W$ and
$0 \in V$. We show that $W$ and $V$ meet.

There is $\varepsilon$ with $0 < \varepsilon \le 1$ and $(-\varepsilon, \varepsilon) \setminus K \subseteq V$.
Choose $n$ with $1/n < \varepsilon$. As $1/n \in W$, and the neighbourhoods of $1/n$ in $I_K$ are its Euclidean
neighbourhoods, there is $\delta > 0$ such that $W$ contains every $z \in [-2, 2]$ with $|z - 1/n| < \delta$. The
countable set $K$ contains no nonempty open interval, so some $z \notin K$ satisfies both $|z| < \varepsilon$ and
$|z - 1/n| < \delta$. Then $z \in W \cap V$. $\blacksquare$
