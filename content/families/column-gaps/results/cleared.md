---
name: Emptying the initial layers of a scale partition
order: 12
when: [partitions]
status: lean
lean: TopologyByExample.ColumnGap.Data.cleared_partitions
---
## Statement

Suppose $A_\alpha\cup B_\alpha=R_\alpha$ for all $\alpha>0$.
Replacing $A_0$ and $B_0$ by empty sets gives another gap with finite
column sections and the same positive unions.

## Proof

The positive layers are infinite and unchanged, so strict increase modulo
finite sets persists. A set almost separating the positive layers
would have separated the original initial layers as well, since each is
almost contained in the corresponding layer at $1$. The column sections
remain finite. $\blacksquare$
