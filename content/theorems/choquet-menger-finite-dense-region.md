---
name: A region with finite dense selections in strongly Choquet Menger spaces
kind: general
concerns:
  properties: [strongly-choquet, menger, empty-space-property]
status: lean
lean: TopologyByExample.SatE.exists_open_finite_dense_of_choquet
---
## Statement

In any nonempty [strongly Choquet](../properties/strongly-choquet.md)
[Menger](../properties/menger.md) space $X$ there is a nonempty open
set $W$ such that each open cover of $X$ has a finite subfamily whose
union is dense in $W$ after restriction to $W$.

## Proof

Apply the [open region theorem](choquet-open-selection-region.md)
with $O=X$ and finite selections. $\blacksquare$
