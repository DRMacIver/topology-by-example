---
value: true
status: lean
lean: inferInstance
---
Let $U$ be an open set and $x\in U$. We find an open $M$ with $x\in M\subseteq U$ such that every $c\in X\setminus U$ has
no neighbourhood contained in $\overline M$. Then $\operatorname{int}\overline M$ is a regular open set with
$x\in\operatorname{int}\overline M\subseteq U$. A point $\ell_{z,a}$ belongs to $\overline M$ only if it belongs to $M$,
since it is isolated. So it suffices that every neighbourhood of a point $z\in J\setminus U$ contains a point of
$L_z\setminus M$. For an isolated $c\notin U$ there is nothing to show.

*Case $x=\ell_{y,a}$.* Let $M=\{x\}$. A neighbourhood of $z\in J$ contains uncountably many points of $L_z$, and at most
one of them belongs to $M$.

*Case $x=y\in J$.* Choose $V$ and $C$ for $U$ and $y$ as in the definition of the topology. Let $M$ be the set of all
$w\in U$ with $\pi(w)=y$ or $\pi(w)\in V\setminus C$. This set is open. Let $z\in J\setminus U$. Then $z\ne y$. Moreover
$z\notin V\setminus C$, since $\pi^{-1}(V\setminus C)\subseteq U$. So $L_z\cap M=\varnothing$, and every neighbourhood of
$z$ contains points of $L_z$. $\blacksquare$
