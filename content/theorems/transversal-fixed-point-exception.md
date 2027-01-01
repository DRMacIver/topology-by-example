---
name: 'The exceptional coordinate at an arbitrary product point'
kind: general
concerns:
  properties: [full-transversal-dichotomy, has-nontrivial-convergent-sequence]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.fullAt_pi_iff_unrestricted_or_exception
---
## Statement

The [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $x\in\prod_i X_i$ if and only if at least one of the
following conditions holds.

* The [unrestricted full dichotomy](transversal-overlap.md) holds
  at $x$ in the product.
* For some $i$ the full transversal dichotomy holds at $x_i$ and
  no sequence of distinct points converges to $(x_j)_{j\ne i}$ in
  $\prod_{j\ne i}X_j$.

## Proof

Suppose the ordinary condition holds at $x$ and the unrestricted
one fails there. By the [fixed product theorem](transversal-fixed-product.md)
the unrestricted condition fails at some $x_i$. Split off coordinate
$i$. The section fixing the complementary tuple gives the ordinary
condition at $x_i$ by [restriction](subspace-full-transversal.md).
An injective sequence approaching that tuple would
[provide labels](transversal-product-labels.md) and give the
unrestricted condition at $x_i$.

For sufficiency, the first alternative includes all disjoint rows.
In the second alternative isolate all points of the complementary
product except the given tuple, retaining its neighbourhoods.
No injective sequence then converges anywhere in that space.
Apply the [product theorem without converging labels](transversal-product-no-sequence.md).
At $x$ the neighbourhoods have stayed the same, so the conclusion
holds in the original product. $\blacksquare$
