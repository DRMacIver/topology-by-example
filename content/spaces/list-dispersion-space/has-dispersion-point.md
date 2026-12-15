---
value: true
status: lean
lean: instance
---
## Proof

For a predicate $P$ on $\mathbb{N}$ and $j \in \mathbb{N}$, the set of points $z \ne p$ such that the $j$-th term of $c(z)$ satisfies $P$ is open, since it contains $W(z, j+1)$ around each of its points.

*Off $p$ the space is totally disconnected.* If $x \neq y$ lie in a subset $S \subseteq X \setminus \{p\}$, their codes differ in some term $j$. The sets of points $z \neq p$ whose code has $j$-th term equal to, respectively different from, that of $x$ are disjoint open sets covering $S$, one containing $x$ and the other $y$. So $S$ is not connected.

*Realising prescriptions.* Given $n, m \in \mathbb{N}$ and points $a_0, \dots, a_{n-1}$, let $w_i$ be the word formed by the first $m$ terms of $c(a_i)$, and let $t$ be the list $w_0, w_1, \dots, w_{n-1}$. Then $\sigma^n(t) = p$, and for $i < n$ the point $\sigma^i(t)$ is a list with first word $w_i$, so $\sigma^i(t) \ne p$ and $c(\sigma^i(t))$ agrees with $c(a_i)$ in its first $m$ terms.

*Lemma: if $U$ is open, $x \in U$ and $\sigma^{n+1}(x) = p$, then the closure of $U$ contains a point $y$ with $\sigma^n(y) = p$.* Choose $m$ with $W(x, m) \subseteq U$, and realise $y$ with $\sigma^n(y) = p$ whose iterates $\sigma^i(y)$, $i < n$, agree with $\sigma^i(x)$ in the first $m$ terms of their codes. Let $W(y, k)$ be a basic neighbourhood of $y$, and let $M = \max(k, m)$. For $i < M$ put $a_i = \sigma^i(x)$ if $\sigma^i(y) = p$ and $a_i = \sigma^i(y)$ otherwise, and realise a list $s$ for $M$, $M$ and these points. Then $s \in W(y, k)$: for $i < k$ with $\sigma^i(y) \ne p$ we have $a_i = \sigma^i(y)$. Also $s \in W(x, m)$. Let $i < m$ with $\sigma^i(x) \ne p$. If $\sigma^i(y) = p$, then $a_i = \sigma^i(x)$. Otherwise $i < n$: from time $n$ on, the orbit of $y$ is at $p$ at the times $n, n+2, \dots$ and the orbit of $x$ at the times $n+1, n+3, \dots$, since $\sigma$ interchanges $p$ and $e$, so at every time $i \ge n$ one of them is at $p$. So $c(\sigma^i(s))$ agrees with $c(\sigma^i(y))$, and hence with $c(\sigma^i(x))$, in the first $m$ terms. So $s$ lies in $W(y, k) \cap U$, and $y$ lies in the closure of $U$.

*The space is connected.* Every point reaches $p$ under some iterate of $\sigma$, since $\sigma$ shortens nonempty lists and $\sigma(e) = p$. Let $g$ be a continuous map to a Hausdorff space. We show by induction on $n$ that $g(z) = g(p)$ whenever $\sigma^n(z) = p$. For $n = 0$, $z = p$. Suppose that $\sigma^{n+1}(z) = p$ and $g(z) \neq g(p)$, and separate $g(z)$ and $g(p)$ by disjoint open sets $G$ and $H$. By the lemma, the closure of $g^{-1}(G)$ contains a point $y$ with $\sigma^n(y) = p$. By induction $g(y) = g(p) \in H$, so the neighbourhood $g^{-1}(H)$ of $y$ meets $g^{-1}(G)$, a contradiction. So every continuous map to $\{0, 1\}$ is constant, and the space is connected. Hence $p$ is a dispersion point. $\blacksquare$
