---
value: false
status: lean
lean: TopologyByExample.MADRationalCylinder.not_generated
---
The first projection to $Y$ is continuous, since open sets of the ordinary
product are open in the cylinder. Its section $y\mapsto(y,0)$ is
continuous as well. Indeed, $Y$ is [Noetherian](../noetherian-mad/noetherian.md),
hence compact, so the defining test for openness includes this horizontal
slice.

If $A\subseteq Y$ passes all compact Hausdorff map tests, its preimage
under the first projection passes the same tests by composition. Compact
generation of the cylinder would make this preimage closed, so the
section would make $A$ closed. This would give compact generation of $Y$.

But $Y$ is [countable](../noetherian-mad/countable.md) and
[$T_1$](../noetherian-mad/t1.md), so each singleton is a countable
intersection of open sets. Compact generation would then
[imply sequentiality](../../theorems/gdelta-points-k2-space-implies-sequential.md),
[which fails for $Y$](../noetherian-mad/sequential.md). $\blacksquare$
