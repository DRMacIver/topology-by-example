---
value: true
status: lean
lean: instance
---
We show that every nonempty open set $U$ is injectively path connected in its subspace topology, so the open neighbourhoods of each point form a base of open injectively path connected neighbourhoods.

Let $p \ne q$ in $U$, set $d = q - p$, and choose a nonzero vector $u \in \ell^2$ orthogonal to $d$. For each $a \in \mathbb{R}$, define $\gamma_a : I \to \ell^2$ by
$$\gamma_a(t) = p + t d + a t(1 - t) u.$$
Each $\gamma_a$ is norm-continuous, hence continuous, and injective because the coefficient of $d$ recovers $t$. For $t \in (0, 1)$, the coordinates with respect to the orthogonal nonzero vectors $d$ and $u$ uniquely determine both $t$ and $a$, so the images $\gamma_a((0, 1))$ for distinct $a \in \mathbb{R}$ are pairwise disjoint. Since $C = \ell^2 \setminus U$ is countable, at most countably many parameters $a$ satisfy $\gamma_a(I) \cap C \ne \emptyset$. Choosing $a \in \mathbb{R}$ outside this countable set gives an injective path in $U$ from $p$ to $q$. $\blacksquare$
