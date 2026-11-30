---
value: false
status: lean
lean: TopologyByExample.Mysior.not_countablyParacompactSpace
---
For $k \in \mathbb{N}$ let $a_k = 1/(k + 1)$, so that $0 < a_k \le 1$ and the $a_k$ are
distinct. For $n \in \mathbb{N}$ let $F_n = \{(a_k, 0) : k \ge n\}$.

*The $F_n$ are closed, decreasing, with empty intersection.* They decrease, and a point
$(a_k, 0)$ is not in $F_{k + 1}$, so $\bigcap_n F_n = \emptyset$. Every point outside
$F_n$ has a neighbourhood disjoint from $F_n$: a point off the base line is isolated; a
point $(x, 0) \notin F_n$ has the neighbourhood $W_x$, whose only point on the base line
is $(x, 0)$; and $\infty$ has the neighbourhood $T_1$, which contains no point $(x, 0)$
with $x \le 1$. So $F_n$ is closed.

Suppose that $X$ is countably paracompact. By the theorem on
[decreasing closed sets with empty intersection in a countably paracompact space](../../theorems/countably-paracompact-decreasing-closed-sets.md),
there are open sets $G_n \supseteq F_n$ with $\bigcap_n \overline{G_n} = \emptyset$. We
find a point in every $\overline{G_n}$.

*Crossing points.* For $1 < z < 2$ and $k \in \mathbb{N}$ let
$p_k(z) = (z, z - a_k)$. Its height $t = z - a_k$ satisfies $0 < t < 2$, so $p_k(z)$ is
off the base line and lies on the vertical segment of $W_z$; and
$p_k(z) = (a_k + t, t)$ lies on the slanted segment of $W_{a_k}$. For fixed $z$ the
points $p_k(z)$, $k \in \mathbb{N}$, are distinct, as the $a_k$ are.

*Choice of $z$.* For $n \le k$ let $E_{n,k}$ be the set of $z \in (1, 2)$ with
$p_k(z) \notin G_n$. Since $(a_k, 0) \in F_n \subseteq G_n$ and $G_n$ is open, all but
finitely many points of $W_{a_k}$ lie in $G_n$. The map $z \mapsto p_k(z)$ is injective,
as $z$ is the first coordinate of $p_k(z)$, and sends $E_{n,k}$ into the finite set
$W_{a_k} \setminus G_n$; so $E_{n,k}$ is finite. The union of the countably many sets
$E_{n,k}$ is countable, while $(1, 2)$ is uncountable, so there is $z \in (1, 2)$ in
none of them: $p_k(z) \in G_n$ whenever $n \le k$.

*The point $(z, 0)$ lies in every $\overline{G_n}$.* Fix $n$ and let $U$ be a
neighbourhood of $(z, 0)$. It contains all but finitely many points of $W_z$, so it
contains $p_k(z)$ for some $k \ge n$, since these are infinitely many distinct points of
$W_z$. That point lies in $G_n$, so $U$ meets $G_n$. Hence $(z, 0) \in \overline{G_n}$.

This contradicts $\bigcap_n \overline{G_n} = \emptyset$, so $X$ is not
[countably paracompact](../../properties/countably-paracompact.md). $\blacksquare$
