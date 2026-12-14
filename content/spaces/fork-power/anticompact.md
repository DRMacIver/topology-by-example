---
value: true
status: lean
lean: instance
---
A point $x$ lies in the closure of $\{y\}$ exactly when $y(\alpha) = x(\alpha)$ for every $\alpha$ with $x(\alpha) \in \{a, b\}$. Such a $y$ is $a$ wherever $x$ is $a$, that is, outside a finite set, and takes one of three values on that set; so only finitely many points $y$ have $x$ in the closure of $\{y\}$.

Suppose that a compact set $K$ contains distinct points $u_0, u_1, \dots$. For each point $x$ and each $n$ choose an open set $V_{x,n} \ni x$ that misses $u_n$ unless $x$ lies in the closure of $\{u_n\}$. The space is a [P-space](p-space.md), so $U_x = \bigcap_n V_{x,n}$ is open. Finitely many sets $U_{x_1}, \dots, U_{x_k}$ cover $K$. Every $u_n$ lies in some $U_{x_i}$, so some $x_i$ lies in the closure of $\{u_n\}$. By the first paragraph only finitely many points have one of $x_1, \dots, x_k$ in their closure, a contradiction. So every compact set is finite. $\blacksquare$
