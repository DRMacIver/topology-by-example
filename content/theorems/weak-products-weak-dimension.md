---
name: 'Weak infinite-dimensionality of weak products'
kind: general
concerns: {properties: [weakly-infinite-dimensional, second-countable, metrizable]}
status: lean
lean: TopologyByExample.WeakProduct.weak_dimension_iff
---
## Statement

A [weak product](weak-products-normality.md) $\sigma_b$ of second
countable metrizable spaces is
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md)
if and only if every finite subproduct is weakly infinite-dimensional.

## Proof

*From finite subproducts to the weak product.* We first handle
countable sets of coordinates. The corresponding weak subproduct is
metrizable, hence completely normal. Its countably many finite faces
are closed and cover it. The [closed cover theorem](weakly-infinite-dimensional-closed-cover.md)
therefore gives weak infinite-dimensionality.

Now take any sequence of disjoint closed pairs $A_n,B_n$ in
$\sigma_b$. For each $n$, cover $\sigma_b$ by basic open cylinders
each missing at least one of $A_n,B_n$. The
[weak product is Lindelöf](weak-products-covering.md), since all its
finite faces are second countable. Choose a countable subcover for
each $n$, and let $J$ be the countable set of all coordinates tested
in any of the chosen cylinders.

Let $p$ be projection onto the weak subproduct on $J$. For each $n$,
the closures of $p(A_n)$ and $p(B_n)$ are disjoint. Indeed every point
of the subproduct lifts to a tuple in one of the selected cylinders
for $n$. This cylinder is the full inverse image of an open set
missing at least one of the two projections. Take partitions for the
pairs of closures in the countable subproduct with empty intersection.
Their inverse images are the desired partitions in $\sigma_b$.

*From the weak product to finite subproducts.* Each finite subproduct
embeds as the closed face obtained by fixing all other coordinates at
the centre. Disjoint closed pairs on a closed subspace are still closed
in the ambient space, and ambient partitions restrict to partitions. $\blacksquare$
