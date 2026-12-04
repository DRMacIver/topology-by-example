---
value: true
status: lean
lean: TopologyByExample.CorkscrewDispersionTreeUnit.hasDispersionPoint
---
Because $X$ is [strongly connected](strongly-connected.md) and [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), $X$ is connected. We show that $X \setminus \{a\} = N$ is totally separated, hence totally disconnected, so that $a$ is a dispersion point of $X$.

For any node $w_0 \in N$ and any clopen set $W \subseteq T$ avoiding both $a^-$ and $a^+$, let $H(w_0, W) \subseteq N$ be the set of all nodes whose unique ancestor at depth $d(w_0) + 1$ has the form $(w_0, k, y)$ with $(k, y) \in W$. Every node in $H(w_0, W)$ has depth strictly greater than $d(w_0)$, so $w_0 \notin H(w_0, W)$. For each $w \in N$:
- if $w = w_0$, then $c_w^{-1}(H(w_0, W)) = W$;
- if $w \ne w_0$ and $w \in H(w_0, W)$, then $c_w^{-1}(H(w_0, W)) = T \setminus \{a^+\}$;
- if $w \ne w_0$ and $w \notin H(w_0, W)$, then $c_w^{-1}(H(w_0, W)) = \emptyset$.

In every case both $c_w^{-1}(H(w_0, W))$ and $c_w^{-1}(N \setminus H(w_0, W)) = (T \setminus \{a^+\}) \setminus c_w^{-1}(H(w_0, W))$ are open in $T$. Thus $H(w_0, W)$ and $N \setminus H(w_0, W)$ are both open in $X$, so $H(w_0, W)$ is clopen in $N$.

Let $u, v \in N$ be distinct nodes. Without loss of generality (exchanging the roles of $u$ and $v$ and replacing a clopen separator by its complement if needed), assume $d(v) \le d(u)$. Since $u \ne v$ and $r$ is the unique node of depth $0$, we have $d(u) \ge 1$, so $u = (w_0, k_0, y_0)$ for some $w_0 \in N$ and $(k_0, y_0) \in \mathbb{Z} \times P$. Because every ordinary point of the [scattered](../tychonoff-corkscrew/scattered.md) Hausdorff space $T$ has a compact neighbourhood (formed by three consecutive closed copies of the deleted Tychonoff plank), the compact neighbourhood is zero-dimensional, so every ordinary point $(k_0, y_0)$ has a clopen neighbourhood $W \subseteq T$ avoiding $a^-$, $a^+$, and any given distinct point $q \in T$.

*Case 1: $v$ is not a strict descendant of $w_0$.* Choose a clopen neighbourhood $W \subseteq T$ of $(k_0, y_0)$ avoiding $a^-$ and $a^+$. Then $u \in H(w_0, W)$ and $v \notin H(w_0, W)$.

*Case 2: $v$ is a strict descendant of $w_0$.* Let $(w_0, k_1, y_1)$ be the unique ancestor of $v$ at depth $d(w_0) + 1$. If $(k_1, y_1) = (k_0, y_0)$, then $v$ is a descendant of $u$; together with $d(v) \le d(u)$ this forces $v = u$, a contradiction. Thus $(k_0, y_0) \ne (k_1, y_1)$. Choose a clopen neighbourhood $W \subseteq T$ of $(k_0, y_0)$ avoiding $a^-$, $a^+$, and $(k_1, y_1)$. Then $u \in H(w_0, W)$ and $v \notin H(w_0, W)$.

Therefore $N = X \setminus \{a\}$ is totally separated, hence totally disconnected. $\blacksquare$
