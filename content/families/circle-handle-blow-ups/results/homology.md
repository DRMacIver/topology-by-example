---
name: The two odd degrees of rational homology
status: lean
lean: TopologyByExample.BlowUp.Examples.CircleHandle.rational
order: 3
---
## Statement

The positive rational homology groups of $T$ have dimension one
in degrees $1,d-1$ and $2,4,\ldots,d$, and vanish elsewhere.

## Proof

The [ordinary blow-up around $P$](../../order-complex-blow-ups/index.md)
at the same parameter has
[one rational generator in each positive even degree through $d$](../../order-complex-blow-ups/results/homology.md).
The [sphere product formula](../../../theorems/blow-up-sphere-product-homology.md)
adds one generator in each of the distinct odd degrees $1$ and
$d-1\ge3$. $\blacksquare$
