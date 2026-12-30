---
name: A discrete sequence with intersecting open expansions in a Corson subspace
kind: general
concerns: {properties: [countable-chain-condition, corson-compact, countably-metacompact, finite-dimensional]}
status: lean
lean: TopologyByExample.Independence.Punctured.independent_levels
---
## Statement

Given a [ccc complex](punctured-ccc-complex-extent.md) on uncountable $E$,
[repeat each vertex](ccc-complex-countable-copies.md) with tags in
$\mathbb N$, using the projection $E\times\mathbb N\to E$. In the
punctured space of this new complex let $D_n$ be the singleton
supports with tag $n$.

The $D_n$ are pairwise disjoint, every subunion is closed, and for any
open sets $U_n\supseteq D_n$ the intersection $\bigcap_n U_n$ is
nonempty. This rules out both
[countable metacompactness](discrete-sequence-countable-metacompactness.md)
and [finite covering dimension](discrete-sequence-covering-dimension.md).

## Proof

The singletons form a closed discrete set after puncturing. For each
$i\in E$ choose a basic neighbourhood of the singleton $\{(i,n)\}$
inside $U_n$ and let $F_n(i)$ be the finite set of first coordinates
used in defining the neighbourhood.

Take a [homogeneous sequence avoiding the lists](ccc-complex-avoiding-sequence.md).
The support $\{(i_n,n):n<\omega\}$ gives a point of the space since
each finite subset projects to a face. It belongs to every $U_n$
because all the other chosen coordinates avoid the restrictions of
the neighbourhood selected at $\{(i_n,n)\}$. $\blacksquare$
