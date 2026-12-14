---
value: true
status: lean
lean: instance
---
Since $F$ is T₁, the sets $\{e_s\}$ and $\{t_s, e_s\}$ are closed: their complements satisfy the three conditions for openness. So the closure of $\{t_s\}$ is $\{t_s, e_s\}$, and every open set containing $e_s$ contains $c$ and $t_s$. Hence $e_s$ lies in the closures of $\{c\}$, $\{t_s\}$ and $\{e_s\}$ only, and the centre and each tip lie only in the closure of themselves. So every point lies in the closure of $\{y\}$ for at most three points $y$.

Suppose that a compact set $K$ contains distinct points $u_0, u_1, \dots$. For each point $x$ and each $n$ choose an open set $V_{x,n} \ni x$ that misses $u_n$ unless $x$ lies in the closure of $\{u_n\}$. The space is a [P-space](p-space.md), so $U_x = \bigcap_n V_{x,n}$ is open. Finitely many sets $U_{x_1}, \dots, U_{x_k}$ cover $K$, and every $u_n$ lies in some $U_{x_i}$, so some $x_i$ lies in the closure of $\{u_n\}$. This happens for at most $3k$ points $u_n$, a contradiction. So every compact set is finite. $\blacksquare$
