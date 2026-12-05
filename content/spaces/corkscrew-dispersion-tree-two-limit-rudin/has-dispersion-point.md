---
value: true
status: lean
lean: TopologyByExample.S1ClusterCT1NonT2NonCM.hasDispersionPoint
---
Because $X$ is [strongly connected](strongly-connected.md) and [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), $X$ is connected. We show that $X \setminus \{a\} = N$ is totally disconnected, so that $a$ is a dispersion point of $X$.

First, both $L$ and $D$ are totally disconnected ([the convergent sequence with two limits is totally disconnected](../two-limit-sequence/totally-disconnected.md), and [Rudin’s Dowker space is a P-space](../rudin-dowker-space/p-space.md), hence totally separated and totally disconnected), so their disjoint sum $B = L \sqcup D$ is totally disconnected: any connected subset of $L \sqcup D$ lies inside one of the two clopen summands $L$ or $D$, hence has at most one point.

For any open set $A \subseteq B$, let $H_0(A) = \{w \in N : \rho(w) \in A\}$. Then $\iota^{-1}(H_0(A)) = A$, and for every $w \in N$ the preimage $c_w^{-1}(H_0(A))$ is either $T \setminus \{a^+\}$ (if $\rho(w) \in A$) or $\emptyset$ (if $\rho(w) \notin A$), both open in $T$. Thus $H_0(A)$ is open in $X$, so the stage-$0$ ancestor map $\rho : N \to B$ is continuous.

For any node $w_0 \in N$ and any clopen set $W \subseteq T$ avoiding both $a^-$ and $a^+$, let $H(w_0, W) \subseteq N$ be the set of all nodes whose unique ancestor at depth $d(w_0) + 1$ has the form $(w_0, k, y)$ with $(k, y) \in W$. Every node in $H(w_0, W)$ has depth strictly greater than $d(w_0)$, so $\iota^{-1}(H(w_0, W)) = \emptyset$ and $w_0 \notin H(w_0, W)$. For each $w \in N$:
- if $w = w_0$, then $c_w^{-1}(H(w_0, W)) = W$;
- if $w \ne w_0$ and $w \in H(w_0, W)$, then $c_w^{-1}(H(w_0, W)) = T \setminus \{a^+\}$;
- if $w \ne w_0$ and $w \notin H(w_0, W)$, then $c_w^{-1}(H(w_0, W)) = \emptyset$.

Hence both $H(w_0, W)$ and $N \setminus H(w_0, W)$ are open in $X$, so $H(w_0, W)$ is clopen in $N$.

Now let $C \subseteq N$ be a connected subset and let $u, v \in C$. Because $\rho : N \to B$ is continuous, $\rho(C)$ is a connected subset of the totally disconnected space $B$, so $\rho(u) = \rho(v)$. Suppose for contradiction that $u \ne v$. Exchanging the roles of $u$ and $v$ if needed, assume $d(v) \le d(u)$. If $d(u) = 0$, then $d(v) = 0$ as well, so $u = \rho(u) = \rho(v) = v$, a contradiction. Thus $d(u) \ge 1$, so $u = (w_0, k_0, y_0)$ for some $w_0 \in N$ and $(k_0, y_0) \in \mathbb{Z} \times P$. Because every ordinary point of the [scattered](../tychonoff-corkscrew/scattered.md) Hausdorff space $T$ has a compact neighbourhood (formed by three consecutive closed copies of the deleted Tychonoff plank), every ordinary point $(k_0, y_0)$ has a clopen neighbourhood $W \subseteq T$ avoiding $a^-$, $a^+$, and any given distinct point $q \in T$.

*Case 1: $v$ is not a strict descendant of $w_0$.* Choose a clopen neighbourhood $W \subseteq T$ of $(k_0, y_0)$ avoiding $a^-$ and $a^+$. Then $H(w_0, W)$ is clopen in $N$ with $u \in H(w_0, W)$ and $v \notin H(w_0, W)$, contradicting connectedness of $C$.

*Case 2: $v$ is a strict descendant of $w_0$.* Let $(w_0, k_1, y_1)$ be the unique ancestor of $v$ at depth $d(w_0) + 1$. If $(k_1, y_1) = (k_0, y_0)$, then $v$ is a descendant of $u$, which together with $d(v) \le d(u)$ forces $v = u$, a contradiction. Thus $(k_0, y_0) \ne (k_1, y_1)$. Choose a clopen neighbourhood $W \subseteq T$ of $(k_0, y_0)$ avoiding $a^-$, $a^+$, and $(k_1, y_1)$. Then $H(w_0, W)$ is clopen in $N$ with $u \in H(w_0, W)$ and $v \notin H(w_0, W)$, again contradicting connectedness of $C$.

Therefore every connected subset of $N$ has at most one point, so $N$ is totally disconnected and $a$ is a dispersion point of $X$. $\blacksquare$
