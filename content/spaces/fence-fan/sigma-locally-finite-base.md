---
value: true
status: lean
lean: instance
---
For each $n$ let $\mathcal{B}_n$ consist of the singletons $\{v(A, n)\}$, the sets $S(A, n)$ for $A \subseteq \mathbb{R}$, and the set $T_n$.

*The union of the families $\mathcal{B}_n$ is a base.* Let $U$ be open and $x \in U$. If $x$ is a vertex $v(A, n)$, then $\{x\} \in \mathcal{B}_n$. If $x = e(A, n)$, then $S(A, n) \subseteq U$ by the definition of the topology. If $x$ is the apex, then $T_N \subseteq U$ for some $N$.

*Each family $\mathcal{B}_n$ is locally finite.* The neighbourhood $T_{n+2}$ of the apex meets only the member $T_n$ of $\mathcal{B}_n$. Any other point $y$ has a neighbourhood $b(y)$ with at most three points (the singleton of a vertex, or $S(A, m)$ for an edge point $e(A, m)$). A vertex $v(A, m)$ lies in at most three members of $\mathcal{B}_n$: $\{v(A, n)\}$ if $m = n$, $S(A, n)$ if $m \in \{n, n + 1\}$, and $T_n$; an edge point $e(A, m)$ lies only in $S(A, n)$ if $m = n$ and in $T_n$. So $b(y)$ meets only finitely many members of $\mathcal{B}_n$. $\blacksquare$
