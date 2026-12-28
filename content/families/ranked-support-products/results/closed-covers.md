---
name: 'Open covers indexed by a countably closed order'
order: 8
status: lean
lean: TopologyByExample.RankedSupports.Mixed.closed_cover
---
## Statement

Let $P$ be a nonempty preorder in which every countable chain has
an upper bound. Suppose $U_p$ is open in $Y_k$ for each $p\in P$,
with $U_p\subseteq U_q$ for $p\le q$, and that
$\bigcup_{q\ge p}U_q=Y_k$ for every $p$. Then $U_p=Y_k$ for
some $p$.

## Proof

For a second countable subspace $Z$ and any starting index $p$,
we can find $q\ge p$ with $Z\subseteq U_q$. Enumerate a base of
$Z$. Starting at $p$, raise the current index whenever possible
to put the next basic set inside the corresponding open set.
Take an upper bound $q$ at the end. Each $z\in Z$ lies in some
$U_r$ for $r\ge q$, so a basic neighbourhood of $z$ could already
have been covered at its turn. Thus $z\in U_q$.

For a countable set $S$ of coordinates the points supported on $S$
form a second countable space, by restriction to $2^S$. Cover it
by such a $U_q$. Countably many finite-coordinate cylinders inside
$U_q$ suffice on this subspace. Write $T$ for the union of their
tests. If a point has support missing $T\setminus S$, it agrees
throughout $T$ with its restriction to $S$, extended by zero.
This restriction is still a point, by the admission rules, so
the original point lies in $U_q$.

Repeat for $\omega_1$ stages. At stage $\xi$ start above all
earlier indices and let $S_\xi$ be the union of the earlier
$T_\eta$. Obtain $q_\xi,T_\xi$ as above. Every support is
countable and hence misses one of the pairwise disjoint
increments $T_\xi\setminus S_\xi$. Thus the $U_{q_\xi}$ cover.
By [Lindelöfness](../values/lindelof.md) countably many suffice.
An upper bound for their indices gives the required open set.
$\blacksquare$
