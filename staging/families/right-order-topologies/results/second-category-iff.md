---
name: Of second category if and only if countable sets are bounded
status: lean
lean: Topology.IsUpper.not_isMeagre_univ_iff
order: 12
---
## Statement

Let $X$ be a linearly ordered set with its right order topology. Then $X$ is not the union of
countably many nowhere dense subsets if and only if every countable subset of $X$ has an upper
bound in $X$.

## Proof

Since [every open set is an upper set](open-sets-chain.md), every closed set $F$ is a *lower set*:
$x \in F$ and $y \le x$ imply $y \in F$.

*If every countable subset is bounded above.* Then $X$ is nonempty, since the empty set has an
upper bound. Suppose $X = \bigcup_n N_n$ with each $N_n$ nowhere dense. The closure
$\overline{N_n}$ is not $X$: otherwise its interior would be $X$, which is nonempty. Choose
$u_n \notin \overline{N_n}$, and let $b$ be an upper bound of $\{u_n\}$. Then $b \in N_k$ for some
$k$, and $u_k \le b$; as $\overline{N_k}$ is a lower set containing $b$, it contains $u_k$, a
contradiction.

*If some countable set $C$ has no upper bound.* Every $x \in X$ has some $c \in C$ with $x < c$,
so $X = \bigcup_{c \in C} (\leftarrow, c]$. Each closed ray $(\leftarrow, c]$ is closed, being the
complement of the open ray $(c, \to)$, and has empty interior: there is $d \in C$ with $c < d$,
and an open set $U \subseteq (\leftarrow, c]$ containing a point $y \le c$ would contain $d$,
being an upper set, although $d \notin (\leftarrow, c]$. So $X$ is a countable union of nowhere
dense sets. $\blacksquare$
