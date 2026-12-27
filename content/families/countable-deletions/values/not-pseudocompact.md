---
property: pseudocompact
value: false
when: [hausdorff, regular, hereditarily-lindelof, noncompact]
status: lean
lean: TopologyByExample.CountableDeletion.not_pseudocompact
---
If all continuous real functions on $X'$ were bounded, the same would
hold on $X$. But $X$ is [paracompact](../../../theorems/regular-lindelof-implies-paracompact.md)
and Hausdorff, so pseudocompactness would imply
[compactness](../../../theorems/paracompact-locally-hausdorff-pseudocompact-implies-compact.md). $\blacksquare$
