---
name: Empty initial layers
order: 10
status: lean
lean: TopologyByExample.TwoSidedGap.partitions_cleared
---
## Statement

In the [partition of the shifted tower complements](partition.md), replacing
$A_0,B_0$ by empty sets gives a gap with empty initial layers and
$A_\alpha\cup B_\alpha=H_\alpha$ at each positive $\alpha$.

## Proof

The positive layers are unchanged and infinite, so both families still
increase strictly modulo finite sets. A set separating all positive layers
modulo finite sets would also separate the original initial layers, since
$A_0\subseteq^* A_1$ and $B_0\subseteq^* B_1$. $\blacksquare$
