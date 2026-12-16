---
name: Every countable group occurs as a quotient
status: lean
lean: TopologyByExample.IntegerPuncturedPlane.quotient_group
order: 2
---
## Statement

For every countable group $G$ there is a point of the
[integer-punctured plane](../index.md) at which the fundamental group
maps onto $G$.

## Proof

Label the open intervals $(n,n+1)$ on the horizontal axis by elements
of $G$, using each element at least once. Map the plane with the punctures
removed to the [two-level space](../../../theorems/two-level-group-cover.md)
$X_G$ by sending the lower half-plane to $a$, the upper half-plane to $b$
and the gap labelled $g$ to $p_g$. This is continuous, since the map is
constant on each open half-plane and any neighbourhood of $p_g$ contains
both $a$ and $b$.

Start at height $-1$ under the midpoint of a gap labelled $1$.
Move horizontally to a point under a gap labelled $g$, go straight up
through it to height $1$, return horizontally and descend through the
original gap. In the covering $E_G\to X_G$ the image of this loop lifts
from $a_1$ through $p_{g,1}, b_g, p_{1,g}$ to $a_g$. Indeed, on each
open half-plane keep the lift constant, and at each crossing the two
adjacent values belong to every neighbourhood of the indicated lower point.

The [monodromy homomorphism](../../../theorems/two-level-group-quotient.md)
composed with the induced map on fundamental groups is therefore onto.
Inverting the sheet index if needed to match the convention for composition
preserves surjectivity. $\blacksquare$
