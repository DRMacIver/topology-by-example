---
name: Which members of a countable compact family can one compact set meet?
kind: general
concerns:
  properties: [t2, k1-space, strategically-k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.compact_obstacle_bounds
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md)
[$k_1$-space](../properties/k1-space.md) that is
[strategically $k$-Menger](../properties/strategically-k-menger.md).
Given compact sets $A_0,A_1,\ldots$ in $X$, there are compact sets
$L_0,L_1,\ldots$ such that for every compact $K$ some $j$ satisfies
$$
   K\cap A_n\ne\varnothing\ \Longrightarrow\
   L_j\cap A_n\ne\varnothing
   \qquad(n\in\mathbb N).
$$

## Proof

If $X$ is empty, take all $L_j$ empty. Otherwise fix $p\in X$. We
encode the sets of indices that $K$ can meet by points of Cantor
space. We will find countably many compact bounds for these points.

*Closed families of index sets.* Take the [closed tuple tests](k-cover-obstacle-tests.md)
$D_h$ for the family consisting of the $A_n$ and $\{p\}$. For
$s\in 2^{\mathbb N}$ put $B_n(s)=A_n$ if $s(n)=1$, and
$B_n(s)=\{p\}$ otherwise. Let $Y_h$ consist of the $s$ for which
each finite product $\prod_{n<k}B_n(s)$ contains a tuple passing
$D_h$. Each condition on $k$ depends on only finitely many bits, so
$Y_h$ is closed. The characteristic function of
$\{n:K\cap A_n\ne\varnothing\}$ belongs to some $Y_h$, by applying the
tests to $K\cup\{p\}$.

*One bound on a relatively open set.* Say that $L$ bounds $s$ if it
meets every $A_n$ with $s(n)=1$. Fix $h$ and a nonempty closed subset
$C$ of $Y_h$. In the compact Hausdorff product
$$
    C\times\prod_n(A_n\cup\{p\})
$$
take all pairs $(s,y)$ such that $y_n\in B_n(s)$ for every $n$ and
every initial segment of $y$ passes $D_h$. This is a closed relation.
It projects onto $C$ by compactness, since a passing tuple of any given
length supplies all the shorter ones.

Take a minimal closed subspace $Z$ of this relation still projecting
onto $C$. Such a subspace exists by intersecting chains and using
compactness in each fibre. For any nonempty relatively open $V$ in
$Z$, the image of $Z\setminus V$ is closed and misses a nonempty
relatively open part of $C$. Thus the inverse images of a countable
base of nonempty open sets in $C$ form a $\pi$-base of $Z$.

The continuous maps $(s,y)\mapsto y_n$ are pointwise contained in
compact sets by the second property of $D_h$. The
[local bound for continuous maps](k-game-local-bounds.md) gives a
nonempty open $V$ in $Z$ on which a single compact set $L$ contains
all their values. It bounds every $s$ in the nonempty relatively open
part of $C$ whose fibres lie in $V$.

*Countably many bounds suffice.* In $Y_h$ take the union of all open
sets that admit countably many compact bounds, meaning that each
point is bounded by some member of the family. Second countability
gives a countable subunion, so the union itself admits countably many
bounds. If its closed complement were nonempty, some nonempty open
piece of that complement would have a single compact bound by the
preceding argument. Adjoining this piece would give a larger open set
with countably many bounds, a contradiction. Combining the families
for all $h$ gives the required sequence. $\blacksquare$
