---
name: From a square of uncountable tightness to a join of group topologies
kind: general
status: lean
lean: TopologyByExample.FrechetJoin.exists_join_of_square
concerns:
  properties: [admits-topological-group-structure, frechet-urysohn, countable-tightness, t2]
  operators: [product]
---
## Statement

Suppose a [Hausdorff](../properties/t2.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) abelian
[topological group](../properties/admits-topological-group-structure.md)
has a square of uncountable [tightness](../properties/countable-tightness.md).
Then some group admits two Hausdorff Fréchet–Urysohn group topologies
whose join has uncountable tightness. Here the **join** is the
coarsest topology finer than both.

## Proof

Write $G$ for the given group and $G_d$ for the same group with the
discrete topology. In $G\times G_d^{\mathbb N}$ take the subgroup
$$
E=\{(x,s):s(n)=x\text{ for all sufficiently large }n\}.
$$
Give it the subspace topology $\tau$. Since $G_d^{\mathbb N}$ is
first countable, the [product is Fréchet–Urysohn](product-frechet-group-first-countable.md).
So is $E$, since a sequence from a subset converging in the ambient
space to a point of $E$ converges in $E$.

Projection to $s$ is an injective continuous homomorphism. It induces
a coarser first-countable Hausdorff group topology $\mu$ on $E$.
On $E\times E$ take
$$
\tau\times\mu\qquad\text{and}\qquad \mu\times\tau.
$$
These are Hausdorff group topologies, again Fréchet–Urysohn by the
product theorem. Their join is $\tau\times\tau$. Both are coarser
than this topology, and together they supply the inverse images of
all $\tau$-open sets under both projections.

Projection $(x,s)\mapsto x$ maps $(E,\tau)$ continuously and openly
onto $G$. Indeed, a basic neighbourhood restricts $x$ to an open
neighbourhood in $G$ and prescribes finitely many entries of $s$.
For every permitted $x$, one can fill all other entries with $x$.

Thus $(E\times E,\tau\times\tau)$ maps continuously and openly onto
$G\times G$. Such maps preserve countable tightness. Given a point
in the closure of a subset of the target, take a point above it.
By openness it is in the closure of the inverse image of that subset.
Any countable witness upstairs maps to a countable witness downstairs
by continuity. Since the square of $G$ has uncountable tightness,
the join must have uncountable tightness as well. $\blacksquare$
