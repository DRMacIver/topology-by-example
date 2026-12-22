---
property: scott
value: false
when: [reduced, later-least]
status: lean
lean: TopologyByExample.WordSum.not_scottTopologySpace
---
Some block other than the first letter of $A$ has a least element $x$. There are blocks before a
block of this kind: this is clear if the letter lies in $A$, in $Z$, or in $B$, since $N$ and $Z$
are not both empty when $B$ is nonempty, and if it lies in $N$ we take its second occurrence. So
$x$ is not the least element of $X$.

Suppose that $x$ has an immediate predecessor $p$. Then $p$ lies in an earlier block, is the
greatest element of that block, and no block lies between the two. This is impossible, since the
sequence of blocks is reduced. So $x$ has no immediate predecessor, and the [criterion for linear
orders](../../../theorems/alexandrov-chain-scott-iff-predecessors.md) shows that the topology is
not the Scott topology. $\blacksquare$
