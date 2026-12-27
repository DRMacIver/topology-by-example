---
property: cw-complex
value: true
status: lean
lean: TopologyByExample.BlowUp.Examples.CircleHandle.cw
lean_proof: TopologyByExample.BlowUp.Examples.CircleHandle.cw k r
---
Choose the simplex as in the [construction of the ordinary blow-up](../../order-complex-blow-ups/values/cw.md).
The [radial parametrisation](../../../theorems/radial-marked-homeomorphism.md)
takes the marked corner to a vertex of this simplex. The
product of the two sphere characteristic maps takes the
same corner to the common vertex of the two axes. On each
side the whole boundary lands in cells of dimension below $d$.

The [joining cylinder](../../../theorems/connected-sum-cylinder-ball.md)
has a marked open $d$-cell whose exterior carries the remaining
cells of the two summands and a joining edge. Keep these exterior
cells. Add the cells of the exceptional divisor, the radial edge
from a vertex of that divisor to the marked vertex, and the open
$d$-cell of all other interior radii as in the
[ordinary blow-up](../../order-complex-blow-ups/values/cw.md).
This gives a finite CW structure. $\blacksquare$
