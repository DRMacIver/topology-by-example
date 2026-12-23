---
value: true
status: lean
lean: instance
---
Because $X$ is [strongly connected](strongly-connected.md) and [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md), $X$ is connected. We show that $X \setminus \{a\} = N$ is totally separated, hence totally disconnected, so that $a$ is a dispersion point of $X$.

First, for any clopen subset $W \subseteq D$, let $H_0(W) = \{w \in N : \rho(w) \in W\}$. Then $\iota^{-1}(H_0(W)) = W$, and for every $w \in N$ the preimage $c_w^{-1}(H_0(W))$ is $T \setminus \{a^+\}$ if $\rho(w) \in W$ and $\emptyset$ otherwise; the same holds for $H_0(D \setminus W) = N \setminus H_0(W)$. Hence $H_0(W)$ is clopen in $N$.

Second, for any node $w_0 \in N$ and any clopen set $W \subseteq T$ avoiding both $a^-$ and $a^+$, let $H(w_0, W) \subseteq N$ be the set of all nodes whose unique ancestor at depth $d(w_0) + 1$ has the form $(w_0, k, y)$ with $(k, y) \in W$. Every node in $H(w_0, W)$ has depth strictly greater than $d(w_0)$, so $w_0 \notin H(w_0, W)$. We have $\iota^{-1}(H(w_0, W)) = \emptyset$, and for each $w \in N$:
- if $w = w_0$, then $c_w^{-1}(H(w_0, W)) = W$;
- if $w \ne w_0$ and $w \in H(w_0, W)$, then $c_w^{-1}(H(w_0, W)) = T \setminus \{a^+\}$;
- if $w \ne w_0$ and $w \notin H(w_0, W)$, then $c_w^{-1}(H(w_0, W)) = \emptyset$.

Thus both $H(w_0, W)$ and $N \setminus H(w_0, W)$ are open in $X$, so $H(w_0, W)$ is clopen in $N$.

Let $u, v \in N$ be distinct nodes. Exchanging the roles of $u$ and $v$ and replacing a clopen separator by its complement if needed, assume $d(v) \le d(u)$.

*Case 1: $d(u) = 0$.* Then $d(v) = 0$, so $u = \iota(b_1)$ and $v = \iota(b_2)$ for distinct points $b_1, b_2 \in D$. Because Balogh’s Dowker space $D$ is [zero-dimensional](../balogh-dowker/zero-dimensional.md) and [Hausdorff](../balogh-dowker/t2.md), it is [totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md). Choose a clopen set $W \subseteq D$ with $b_1 \in W$ and $b_2 \notin W$; then $H_0(W)$ is clopen in $N$ with $u \in H_0(W)$ and $v \notin H_0(W)$.

*Case 2: $d(u) \ge 1$.* Write $u = (w_0, k_0, y_0)$. Let $t=(k_0,y_0)$, and let $q\ne t$ be a point of $T$. We first find a clopen set $W\subseteq T$ that contains $t$ but none of the points $a^-,a^+,q$.

The sets $((\beta,\alpha]\times F)\cap P$ with $\beta<\alpha\le\omega_1$ and the sets $([0,\alpha]\times F)\cap P$, where $F$ is $\{n\}$ or $(m,\omega]$, are clopen in $P$. So $y_0$ has arbitrarily small clopen neighbourhoods $V$ in $P$. Choose $V$ disjoint from each of the two edges of $P$ (the top edge and the right edge) that does not contain $y_0$. If $q=q_j(z)$ with $z\ne y_0$, choose $V$ with $z\notin V$ as well.

Let $W$ be the union of the sets $q_n(V)$ over the one or two integers $n$ with $q_n(y_0)=t$. If there are two such $n$, their planks are glued along the edge that contains $y_0$, and $V$ does not meet the other edge. If there is one, $V$ meets neither edge. So the preimage of $W$ in the disjoint union of the planks and the two ends consists of one or two copies of $V$. This preimage is clopen, so $W$ is clopen in $T$. It contains neither end. The only point of the form $q_n(y_0)$ in $W$ is $t$, so $q\notin W$.

We now separate $u$ and $v$. If $v$ is not a strict descendant of $w_0$, choose $W$ avoiding $a^-$ and $a^+$; then $u \in H(w_0, W)$ and $v \notin H(w_0, W)$. If $v$ is a strict descendant of $w_0$, let $(w_0, k_1, y_1)$ be the unique ancestor of $v$ at depth $d(w_0) + 1$. Since $d(v) \le d(u)$ and $u \ne v$, we have $(k_0, y_0) \ne (k_1, y_1)$; choosing $W$ avoiding $a^-$, $a^+$, and $(k_1, y_1)$ gives $u \in H(w_0, W)$ and $v \notin H(w_0, W)$.

Therefore $N = X \setminus \{a\}$ is totally separated, hence totally disconnected. $\blacksquare$
