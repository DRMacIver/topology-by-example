---
value: false
status: lean
lean: TopologyByExample.FiniteCircleEarring.not_semiSimple
---
Each four-point circle is a retract. Fix that circle and send every
point outside it to $o$. The inverse image of an open set missing
$o$ is open by the first condition in the definition. If the open set
contains $o$, its inverse image also has finite complement and contains
every upper point.

The circle is the two-level space for the group of order two.
Its fundamental group [maps onto that group](../../theorems/two-level-group-quotient.md).
Since the circle is path connected, it has an essential loop based at
$o$. The loop remains essential in the bouquet, as any contraction
would project under the retraction to a contraction in the circle.
Every neighbourhood of $o$ contains a whole circle, hence an essential
loop based at $o$. $\blacksquare$
