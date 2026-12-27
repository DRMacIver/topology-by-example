---
name: Rationally acyclic manifolds from small covers and finite orders
kind: general
concerns: {properties: [rationally-acyclic, compact, topological-manifold]}
status: lean
lean: TopologyByExample.BlowUp.Around.CoverSum.rational
---
## Statement

Let $P$ be a finite order with rationally acyclic realisation and
$k$ a positive integer with $4k>\#P$. Take the
[rationally acyclic small cover](../spaces/rationally-acyclic-small-cover/index.md)
$U$ and the manifold $M$ of disjoint face pairs around $P$ on
$4k+3$ vertices. The [connected sum](face-pair-sum-retraction.md)
$U^k\mathbin{\#}M$ along the product cube on the clique
$\{1,2,5,6\}$ and a top simplex of $M$ is rationally acyclic.

## Proof

A clique omitting $10$ has at most two vertices in each
pentagon. A clique containing $10$ has the same bound in
the pentagons and cannot have two in each. Such pairs would
contain both $0$ and $5$, which are nonadjacent. Thus
$\{1,2,5,6\}$ is a largest clique. Mark the
[cube on this clique](marked-cubical-quotient.md), with all
other coordinates fixed at one, and take its
[product](marked-cell-power.md) in $U^k$.

The power is compact and path connected, and its rational
acyclicity follows by [taking products](product-of-rationally-acyclic-spaces.md).
It is a $4k$-manifold, since finite products of charts are
charts. Removing the centre of the product cube therefore
leaves a path-connected space, as on the
[pair manifold side](face-pair-sum-homology.md). These two
punctured spaces cover the sum and meet along a nonempty
open cylinder. Hence the sum is path connected. Its
[positive rational homology](face-pair-sum-homology.md)
agrees with that of $U^k$ and vanishes. $\blacksquare$
