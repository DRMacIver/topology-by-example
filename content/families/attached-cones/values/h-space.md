---
property: h-space
value: true
status: lean
lean: TopologyByExample.AttachedCone.admitsHSpace
---
Let $e$ be the zero of the line at the apex. Use constant
multiplication with value $e$. First project onto the zero section
and run the [radial expansion](../../../theorems/uniform-cone-h-space.md)
from the apex to this projection. Then recover the line coordinates
by multiplying their original values by a parameter increasing
from zero to one.

For the second homotopy, send each point to its path in the
compact-open path space. This map is continuous on the zero section
and on each line, hence continuous. Evaluation is continuous because
the parameter interval is locally compact Hausdorff. Together the
homotopies join the constant map to the identity while fixing $e$. $\blacksquare$
