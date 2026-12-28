---
name: A disjoint base decomposition from a cover meeting countably many basic sets per member
kind: general
concerns: {properties: [sigma-locally-countable-base, sigma-disjoint-base]}
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.HasCover.disjoint
---
## Statement

Let $\mathcal B=\bigcup_j\mathcal B_j$ be a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
for $X$, with each $\mathcal B_j$ locally countable. Suppose $X$ has a
cover $\bigcup_i\mathcal D_i$ by countably many locally finite families
of subsets, each subset meeting only countably many members of
$\mathcal B$. Then $X$ has a [σ-disjoint base](../properties/sigma-disjoint-base.md).

## Proof

For each pair $i,j$ let $\mathcal C_{ij}$ consist of the members
$W\in\mathcal B$ satisfying three conditions.

* $W$ meets a member of $\mathcal D_i$.
* $W$ meets only countably many members of $\mathcal B_j$.
* Some $V\in\mathcal B_j$ contains $W$ and meets only finitely many
  members of $\mathcal D_i$.

These families together form a base. Given $x$ in an open set $U$,
take $i$ such that some member of $\mathcal D_i$ contains $x$. Take a
basic neighbourhood $V$ inside $U$ meeting only finitely many members
of $\mathcal D_i$. Choose $j$ with $V\in\mathcal B_j$, then shrink
$V$ to a basic neighbourhood $W$ meeting only countably many members
of $\mathcal B_j$.

Fix $W\in\mathcal C_{ij}$. If $W'\in\mathcal C_{ij}$ meets $W$, there
are only countably many possibilities for its witness $V'$ in the
third condition, since $V'$ meets $W$. For each such $V'$, the set
$W'$ must meet one of the finitely many members of $\mathcal D_i$
meeting $V'$. Each of these meets only countably many basic sets.
Thus $W$ meets only countably many members of $\mathcal C_{ij}$.

Each component of the intersection graph of $\mathcal C_{ij}$ is
countable, since only countably many vertices can be reached from a
given vertex in finitely many steps. Number the members of each
component injectively by natural numbers. Members with the same
number are pairwise disjoint, giving the required decomposition.
$\blacksquare$
