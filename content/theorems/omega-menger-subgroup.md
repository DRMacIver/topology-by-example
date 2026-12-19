---
name: Menger subgroups from ω-Menger spaces
kind: general
concerns:
  properties: [menger, omega-menger]
  operators: [free-topological-group]
status: lean
lean: TopologyByExample.CoverGames.exists_menger_subgroup
---
## Statement

Let $X$ be an infinite [$\omega$-Menger](../properties/omega-menger.md)
space and $i\colon X\to E$ a continuous injection into a topological
group. There is a [Menger](../properties/menger.md) subgroup of $E$
containing $i(X)$ and having cardinality $|X|$.

## Proof

Extend $i$ to a continuous homomorphism on the
[free topological group](../operators/free-topological-group.md) $F(X)$.
Its image $G$ contains $i(X)$. Since
[$F(X)$ is Menger](free-topological-group-menger.md), so is its
[continuous image](selection-countable-continuous-images.md) $G$.

Every element of $F(X)$ is represented by a finite word in generators
and their inverses. Since $X$ is infinite, there are only $|X|$ such
words. Thus $|X|=|i(X)|\le |G|\le |F(X)|\le |X|$. $\blacksquare$
