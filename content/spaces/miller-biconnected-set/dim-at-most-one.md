---
value: true
status: lean
lean: TopologyByExample.MillerBiconnectedSet.dimAtMostOneSpace
---
## Proof

We show that $M$ is the union of two [zero-dimensional](../../properties/zero-dimensional.md)
subspaces, and that a separable metric space with this property has dimension at most one.

*$M$ is the union of two zero-dimensional subspaces.* The space $K$ containing $M$ is homeomorphic
to the [bucket-handle continuum](../bucket-handle/index.md) $B$, the inverse limit of copies of
$I$ under the tent map $T(t) = \min(2t, 2 - 2t)$, so it suffices to show that every subspace of $B$
is the union of two zero-dimensional subspaces. A number $t \in I$ is rational exactly when $T(t)$
is. Since $x_n = T(x_{n+1})$ for a point $(x_n)_n$ of $B$, either every coordinate of a point of $B$
is rational or none is. Let $B_{\mathbb{Q}}$ be the set of points with rational coordinates and
$B_{\mathbb{P}}$ the set of points with irrational coordinates, so $B = B_{\mathbb{Q}} \cup
B_{\mathbb{P}}$.

Each coordinate $x_k$ with $k < n$ is a continuous function of $x_n$, so the sets
$\pi_n^{-1}((a, b))$, for $n \in \mathbb{N}$ and real $a < b$, form a base of $B$. Since both the
rationals and the irrationals are dense in $\mathbb{R}$, the sets with rational $a, b$ still form a
base, and so do the sets with irrational $a, b$. The closure of $\pi_n^{-1}((a, b))$ lies in
$\pi_n^{-1}([a, b])$, so its frontier is contained in $\pi_n^{-1}(\{a, b\})$. When $a$ and $b$ are
rational, this frontier misses $B_{\mathbb{P}}$, so the trace of $\pi_n^{-1}((a, b))$ on
$B_{\mathbb{P}}$ is open and closed in $B_{\mathbb{P}}$; these traces form a base of
$B_{\mathbb{P}}$, which is therefore zero-dimensional. In the same way, the basic sets with
irrational endpoints show that $B_{\mathbb{Q}}$ is zero-dimensional. A subspace $Y \subseteq B$ is
the union of $Y \cap B_{\mathbb{Q}}$ and $Y \cap B_{\mathbb{P}}$, and these are zero-dimensional,
because the traces of a base of open and closed sets form such a base of a subspace.

*A separable metric space $X = S_1 \cup S_2$ with $S_1$, $S_2$ zero-dimensional has dimension at
most one.* The space $X$ is regular and second countable. Let $(U_j)_{j < m}$ be a finite open
cover of $X$. For $i = 1, 2$, there is a pairwise disjoint family of open subsets of $X$ refining
the cover and covering $S_i$, by the theorem on
[disjoint open refinements near a zero-dimensional subspace](../../theorems/zero-dimensional-disjoint-neighbourhoods.md).
Assign each member of the two families to some $U_j$ containing it, and let $V_j$ be the union of
the members assigned to $U_j$. The sets $V_j$ are open, $V_j \subseteq U_j$, and they cover
$S_1 \cup S_2 = X$. A point of $X$ lies in at most one member of each family, so it lies in at most
two of the sets $V_j$. Hence $\dim X \le 1$.

The space $M$ is a subspace of the plane, so it is separable and metrizable, and the two parts give
$\dim M \le 1$. $\blacksquare$

Since [spaces of dimension at most one are finite-dimensional](../../theorems/dim-at-most-one-implies-finite-dimensional.md),
$M$ is finite-dimensional.
