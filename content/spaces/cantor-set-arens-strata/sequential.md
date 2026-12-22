---
value: false
status: lean
lean: TopologyByExample.ArensCantor.not_sequentialSpace
---
Let $D=P\setminus\{e,\omega\}$ and let $E=r^{-1}(D)$. We show that $E$ is sequentially closed but not closed.

(1) No sequence in $D$ converges to $e$, because $\{e\}$ is open. Let $d_0,d_1,\dots$ be a sequence in $D$, and suppose that it converges to $\omega$. The set $P\setminus\{o\}$ is an open neighbourhood of $\omega$, so we may assume that $d_k\in\{p_{m,n},q_{m,n}\}$ with $(m,n)=a_k$ for all $k$. For each $m$ the set of points of $P\setminus\{o\}$ other than all $p_{m,n}$ and $q_{m,n}$ with $n\in\mathbb N$ is an open
neighbourhood of $\omega$. So for each $m$ there are only finitely many $k$ such that $a_k$ has the first coordinate $m$. Hence $\{e,\omega\}\cup\{p_a,q_a:a\neq a_k\text{ for all }k\}$ is an open neighbourhood of $\omega$ that contains no $d_k$, a contradiction.

(2) If a sequence in $E$ converges to $x$, then its image under $r$ is a sequence in $D$ that converges to $r(x)$, since $r$ is continuous on the refined space. By (1) we have $r(x)\in D$, so $x\in E$.

(3) Let $x$ be a point with $r(x)=\omega$. A basic neighbourhood of $x$ has the form $U\cap r^{-1}(W)$ with $x\in U$ and $\omega\in W$. There are $m$ and $n$ with $p_{m,n}\in W$, and by density $U$ meets $r^{-1}(p_{m,n})\subseteq E$. So $x$ lies in the closure of $E$, but $x\notin E$. $\blacksquare$
