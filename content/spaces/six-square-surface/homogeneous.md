---
value: true
status: lean
lean: TopologyByExample.CWSurface.homogeneous
lean_proof: TopologyByExample.CWSurface.homogeneous false
---
Each horizontal edge $e_i$ at either end belongs to the two cylinders
with $j\ne i$. Each vertical edge belongs to the two squares of a single
cylinder. Thus a point inside an edge has a disc neighbourhood formed
from two half-discs.

At a vertex, the three horizontal edge directions and the three vertical
directions alternate around a hexagon. Indeed the vertical direction
for $C_j$ forms a square corner with exactly the horizontal directions
$e_i$ for $i\ne j$. These six corners give the cone on the hexagon,
hence another disc neighbourhood. Points inside squares already have
disc neighbourhoods. Since the surface is [Hausdorff](cw-complex.md)
and [connected](connected.md), [the homeomorphism group acts
transitively](../../theorems/locally-n-euclidean-connected-t2-implies-homogeneous.md). $\blacksquare$
