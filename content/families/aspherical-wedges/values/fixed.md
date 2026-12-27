---
property: fixed-point-property
value: true
status: lean
lean: TopologyByExample.AsphericalWedges.fixed
lean_proof: "TopologyByExample.AsphericalWedges.fixed m o"
---
For $A$, the [comparison](../../../theorems/kan-thurston-finite-orders.md)
induces isomorphisms on integral and rational homology, so the
[four-square fixed-point theorem](../../../theorems/four-square-homology-equivalence.md)
applies. For $B$ the comparison also induces isomorphisms with mod-two
coefficients, as required by the
[suspended plane fixed-point theorem](../../../theorems/suspended-plane-homology-equivalence.md).
The remaining summands are [rationally acyclic](euler.md), so they
have the [fixed-point property](../../../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md)
as compact CW complexes.

Let $f:Z\to Z$ be continuous. If $f(p)\ne p$, take the summand
containing $f(p)$ and follow the restriction of $f$ to this summand by
the retraction collapsing all others to $p$. The resulting self-map
has a fixed point distinct from $p$. Only that point retracts to
it, so $f$ fixes it as well. $\blacksquare$
