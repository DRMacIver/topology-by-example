---
property: biconnected
value: false
when: [compact, hausdorff, uncountable]
status: lean
lean: TopologyByExample.CountableDeletion.not_biconnected
---
The compact Hausdorff space $X$ is
[not biconnected](../../../theorems/compact-t2-biconnected-implies-subsingleton.md).
Since compact Hausdorff spaces are completely regular, every connected
subset of $X$ [remains connected](../../../theorems/countable-deletion-connected-subsets.md).
A separation of $X$ remains a separation of $X'$, and a partition of $X$
into two nondegenerate connected sets still has that property in $X'$. $\blacksquare$
