---
value: false
status: lean
lean: TopologyByExample.HeightLines.not_closedRetracts
---
Fix $z\ne p$. The map sending $p$ to $z$ and fixing all other points
is a retraction onto the punctured space. Indeed, the inverse image of
an open set missing $z$ is the set with $p$ removed. For one containing
$z$ it is the set with $p$ adjoined. The latter is open since a basic
neighbourhood of $z$ can be enlarged to contain $p$ simply by omitting
$p$ from the finite list of deleted points. No branch contains $p$.

Every basic neighbourhood of $p$ contains points of positive height
by the [interval argument](hyperconnected.md), so the retract is not
closed. $\blacksquare$
