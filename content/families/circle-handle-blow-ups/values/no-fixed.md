---
property: fixed-point-property
value: false
status: lean
lean: TopologyByExample.BlowUp.Examples.CircleHandle.noFixed
lean_proof: TopologyByExample.BlowUp.Examples.CircleHandle.noFixed k r
---
Project $C$ to the circle through its second summand.
The first sphere axis is a section and misses the
[open cell of the cylinder](../../../theorems/connected-sum-cylinder-ball.md).
Composing the projection with [blow-down](../../../theorems/blow-up-down.md)
and lifting the section gives $p:T\to S^1$ and $s:S^1\to T$
with $p\circ s=1_{S^1}$. A fixed point of
$x\mapsto s(-p(x))$ would project to a fixed point of the
antipodal map. $\blacksquare$
