---
name: The homotopy type determines the parameter
status: lean
lean: TopologyByExample.BlowUp.CoverExample.parameter
order: 4
---
## Statement

If $C_r$ and $C_s$ are homotopy equivalent, then $r=s$.

## Proof

Both manifolds are [nonempty](../values/nonempty.md) and
[compact](../values/compact.md). Their
[dimensions](charts.md) are at least two and hence
[agree under a homotopy equivalence](../../../theorems/manifold-dimension-homotopy.md).
Thus $4(r+9)=4(s+9)$, giving $r=s$. $\blacksquare$
