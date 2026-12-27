---
name: A free action by simultaneous rotations
status: lean
lean: TopologyByExample.GateRigid.free_rotation
---
## Statement

If simultaneous rotation by $z\in S^1$ fixes any point of $B$, then
$z=1$. Here rotation leaves the parameter unchanged and acts on
each cell by $(v,u)\mapsto(z^2v,zu)$.

## Proof

Take a cell indexed by a pair of rational endpoints in decreasing
order. The whole cylinder is never available, so $u$ lies on the
unit circle. The equality $zu=u$ gives $z=1$. $\blacksquare$
