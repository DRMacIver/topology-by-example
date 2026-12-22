---
property: scott
value: true
when: [no-later-least]
status: lean
lean: TopologyByExample.WordSum.scottTopologySpace
---
By the [criterion for linear orders](../../../theorems/alexandrov-chain-scott-iff-predecessors.md),
we show that every element $x$ that is not the least has an immediate predecessor. If $x$ is not
the least element of its block, its predecessor in the block will do. If $x$ is the least element
of its block, that block is the first letter of $A$, so $x$ is the least element of $X$.
$\blacksquare$
