---
value: false
status: lean
lean: TopologyByExample.Rectangles.not_locallyRelativelyCompact_X
---
## Proof

We show that no nonempty closed set $K$ is compact. It follows that no point has a neighbourhood with compact closure. Write $h_1$ for the first coordinate of $h$. The sets $U_n = \{(h, f, r) : h_1 \ge n\}$ for $n \in \mathbb{Z}$ are upper sets, so they are open, and they cover $X$. If $K$ were compact, finitely many of them would cover $K$, and since $U_n \supseteq U_m$ for $n \le m$ there would be $n$ with $K \subseteq U_n$. Take $(h, f, r) \in K$ and let $h' = (n - 1, h_2)$, where $h = (h_1, h_2)$. Since $h_1 \ge n$, we have $h' \le h$, and so $(h', f, r) \le (h, f, r)$. The closed set $K$ is a lower set, so $(h', f, r) \in K$. This point is not in $U_n$, a contradiction. $\blacksquare$
