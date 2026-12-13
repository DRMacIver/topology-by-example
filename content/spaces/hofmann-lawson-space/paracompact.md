---
value: false
status: lean
lean: TopologyByExample.HofmannLawsonSpace.not_paracompactSpace
---
## Proof

Fix $(x,y)$ in the space. Its closure consists of the points
$(x,t)$ in the space with $t\ge y$, by the lower-ray topology on
the second factor. The heights in this closure have no greatest element,
since either the rational or the irrational heights occur throughout
$[y,1)$. The open sets given by heights strictly below each of these
heights thus cover the closure with no finite subcover. This contradicts
[compactness of point closures in a paracompact space](../../theorems/paracompact-point-closures-compact.md). $\blacksquare$
