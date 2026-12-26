---
name: An obstruction from compact sets indexed by the binary tree
kind: general
concerns:
  properties: [t2, k1-space, k-lindelof]
status: lean
lean: TopologyByExample.CoverGames.Hausdorff.antichain_contradiction
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md)
[$k_1$-space](../properties/k1-space.md) that is
[$k$-Lindelöf](../properties/k-lindelof.md). Suppose that to each
finite binary word $t$ we assign a compact set $B_t\subseteq X$.
On every infinite branch suppose that some compact set meets $B_t$
for every prefix $t$ of the branch.

Then some compact set meets $B_t$ for infinitely many pairwise
incomparable words $t$.

## Proof

Suppose otherwise. Write $[t]$ for the cylinder of branches extending
$t$. We will construct a $k$-cover with no countable $k$-subcover.
For open $U\subseteq X$ put
$$
  E(U)=\bigcup\{[t]:B_t\cap U=\varnothing\}.
$$
Use as cover members those $U$ for which $E(U)$ is dense in Cantor
space. Each $B_t$ is nonempty by the hypothesis on branches, so
$X$ itself is excluded.

*Every compact set is covered.* Given compact $K$, take the words
$t$ minimal under extension with $B_t\cap K=\varnothing$.
These form an antichain. The union of the corresponding $B_t$ is
closed, since every compact set meets only finitely many of them,
each $B_t$ is closed, and compact subspaces determine closedness in
$X$. Its open complement $U$ contains $K$.

The cylinders of these minimal words have dense union. Otherwise
some cylinder misses all of them. Every extension of its defining
word would then have $B_t$ meeting $K$. Appending any number of
zeros followed by a one gives an infinite antichain of such
extensions. This contradiction proves density, hence also density
of $E(U)$.

*No countable family suffices.* For countably many members $U_n$,
Baire's theorem gives a branch in $\bigcap_n E(U_n)$. Some compact
set meets the $B_t$ along the entire branch. For every $n$ one
of these sets is disjoint from $U_n$, so the compact set lies in
no $U_n$. This contradicts the $k$-Lindelöf property.
$\blacksquare$
