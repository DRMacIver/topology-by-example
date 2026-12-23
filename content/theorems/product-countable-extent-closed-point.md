---
name: Countable extent in products with a closed point in one factor
kind: transfer
operator: product
clauses:
  - [~arg2.has-closed-point, ~result.countable-extent, arg1.countable-extent]
exchange: true
status: lean
lean: TopologyByExample.countableExtent_of_prod_hasClosedPoint
lean_proof: "fun _ h ↦ TopologyByExample.countableExtent_of_prod_hasClosedPoint h"
---
## Statement

If $Y$ has a [closed point](../properties/has-closed-point.md) and
$X\times Y$ has [countable extent](../properties/countable-extent.md),
then $X$ has countable extent.

The same holds with the two factors exchanged.

## Proof

For a closed point $y$ of $Y$, the slice $X\times\{y\}$ is closed.
An uncountable closed discrete subset of $X$ would give one in this
slice and hence in the whole product.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
