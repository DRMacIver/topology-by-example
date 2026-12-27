---
property: cw-complex
value: true
status: lean
lean: TopologyByExample.BlowUp.Examples.Handled.cw
lean_proof: TopologyByExample.BlowUp.Examples.Handled.cw k r
---
As in the [decomposition for the manifold of pairs](../../order-complex-blow-ups/values/cw.md)
all simplices of $M$ have dimension at most $d$, and a
$d$-simplex exists. Use the [radial change of coordinates](../../../theorems/radial-marked-homeomorphism.md)
to send the all-ones corner to a vertex of that simplex.
The product disk of the spheres sends this corner to the
common vertex of the axes. The attaching spheres of both
$d$-cells lie in lower-dimensional cells.

The [joining cylinder](../../../theorems/connected-sum-cylinder-ball.md)
therefore supplies a marked $d$-cell and a finite cell structure
on its exterior. Keep those exterior cells. As in the
[blow-up construction](../../order-complex-blow-ups/values/cw.md)
add the cells of $\mathbb{CP}^{n-1}$, the edge from one of its
vertices to the marked vertex, and one $d$-cell for the remaining
radii. This is a finite CW structure on $T$. $\blacksquare$
