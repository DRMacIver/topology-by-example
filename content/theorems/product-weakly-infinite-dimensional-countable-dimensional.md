---
name: Weak infinite dimension of products with a countable-dimensional factor
kind: transfer
operator: product
clauses:
  - [~arg1.t2, ~arg1.sigma-compact, ~arg1.weakly-infinite-dimensional, ~arg2.second-countable, ~arg2.countable-dimensional, ~result.completely-normal, result.weakly-infinite-dimensional]
  - [~arg1.second-countable, ~arg1.countable-dimensional, ~arg2.t2, ~arg2.sigma-compact, ~arg2.weakly-infinite-dimensional, ~result.completely-normal, result.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_prod_countableDimensional
lean_proof: >-
  ⟨fun h k l m n o ↦ by
    let := h
    let := k
    let := l
    let := m
    let := n
    let := o
    exact TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_prod_countableDimensional,
  fun h k l m n o ↦ by
    let := h
    let := k
    let := l
    let := m
    let := n
    let := o
    exact TopologyByExample.PolishSpaces.countableDimensional_prod_weaklyInfiniteDimensional⟩
---
## Statement

Let $X$ be a [$\sigma$-compact](../properties/sigma-compact.md)
[Hausdorff](../properties/t2.md)
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md)
space and $Y$ a [second-countable](../properties/second-countable.md)
[countable-dimensional](../properties/countable-dimensional.md) space.
If the [product](../operators/product.md) is
[completely normal](../properties/completely-normal.md), then it is
weakly infinite-dimensional.

## Proof

Cover $X$ by countably many compact subspaces $K_i$ and $Y$ by
countably many zero-dimensional subspaces $Z_j$. Each $K_i$ is closed
in $X$ and hence weakly infinite-dimensional. Each $Z_j$ is Lindelöf.
By the [countable cover theorem](weakly-infinite-dimensional-countable-cover.md)
it suffices to prove the assertion for $K\times Z$ with $K$ compact
and weakly infinite-dimensional and $Z$ zero-dimensional and Lindelöf.

Let $(A_n,B_n)$ be disjoint closed pairs in $K\times Z$. At each
$z\in Z$, apply weak infinite dimension to their sections at $z$.
This gives disjoint open sets $U_n(z),V_n(z)$ in $K$ containing
the respective sections. The unions $U_n(z)\cup V_n(z)$ cover $K$,
so a finite set $F(z)$ of indices suffices.

For each $n$, the same two open sets contain the corresponding
sections at every point of some open neighbourhood $W_n(z)$ of $z$.
Indeed, the projection to $Z$ of the closed set
$A_n\cap((K\setminus U_n(z))\times Z)$ is closed by compactness of $K$,
and similarly for $B_n$.

Every open cover of $Z$ has a disjoint clopen refinement. Take a countable
clopen subcover of a refining clopen cover and subtract the earlier members
from each member. Apply this to the cover by the finite intersections
$\bigcap_{n\in F(z)}W_n(z)$. On each clopen piece, use its chosen $z$
for all indices in $F(z)$. This already ensures coverage of every fibre.
For each remaining index $n$, use a disjoint clopen refinement of the
cover by the $W_n(z)$ to choose a valid pair locally constantly.

The choices at each index are locally constant in the second coordinate,
so they give disjoint open sets in the product containing $A_n,B_n$.
The complements of their unions are partitions with empty intersection.
$\blacksquare$
