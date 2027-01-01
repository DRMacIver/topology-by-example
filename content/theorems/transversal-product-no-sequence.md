---
name: The full transversal dichotomy with a factor having no nontrivial convergent sequence
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.FullAt.prod_of_no_sequence
---
## Statement

Suppose the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $x\in X$ and $Y$ has
[no convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md).
Then the full dichotomy holds at $(x,y)$ in $X\times Y$ for every
$y\in Y$.

## Proof

*Reducing to a finite set of second coordinates.* Fix $y\in Y$
and let $K$ be the intersection of all neighbourhoods of $y$.
The set $K$ contains $y$ and is finite, since any sequence of
distinct elements of $K$ would converge to $y$.

As in the [corresponding argument for $\alpha_{1.5}$](product-alpha-1-5-no-sequence.md),
every countably infinite set $S$ converging to $(x,y)$ has only
finitely many points outside $X\times K$. Indeed its projection to
$Y$ must be finite, since an enumeration without repetitions of an
infinite projection would converge to $y$. Each projected value
outside $K$ is omitted by some neighbourhood of $y$ and so occurs
as the second coordinate of only finitely many points of $S$.

*The dichotomy on $X\times K$.* First give $X\times K$ the topology
[induced](transversal-row-lift.md) by the first projection to $X$.
Every fibre has size $|K|$, so the
[uniform finite bound on fibres](transversal-full-exceptions.md)
gives the full dichotomy at $(x,y)$.

Now give $X\times K$ the subspace topology from $X\times Y$.
The neighbourhoods at $(x,y)$ are the same in the two topologies.
Indeed, for neighbourhoods $U$ of $x$ and $V$ of $y$,
$$
 (U\times V)\cap(X\times K)=U\times K.
$$
These sets form a neighbourhood base in both topologies at this
point. Thus the same sets converge to $(x,y)$, which gives the
dichotomy there in the subspace topology.

*Returning to the product.* Take pairwise disjoint countably
infinite rows $S_n$ converging to $(x,y)$ such that every thinning
admits a converging full transversal. The traces on $X\times K$
are still infinite. Every thinning of the traces is a thinning of
the original rows, and its converging transversal lies in the
subspace. Apply the dichotomy there. The resulting set converges
in the product and misses only finitely many points of each of
infinitely many traces. Since the traces lost only finitely many
points per row, the same holds for the original rows. $\blacksquare$
