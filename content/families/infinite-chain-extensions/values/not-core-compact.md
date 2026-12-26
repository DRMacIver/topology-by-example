---
property: core-compact
value: false
when: [kc]
status: lean
lean: TopologyByExample.InfiniteChain.not_coreCompact_of_kc
lean_proof: 'TopologyByExample.InfiniteChain.not_coreCompact_of_kc o'
---
If $E$ were core-compact, then [$Z$ would be](../results/core-compactness.md).
Being KC, $Z$ is [well-filtered](../../../theorems/kc-implies-well-filtered.md)
and [coherent](../../../theorems/kc-implies-coherent.md).
It would therefore be [locally compact](../../../theorems/well-filtered-core-compact-implies-locally-compact.md)
and hence [Hausdorff](../../../theorems/t1-well-filtered-coherent-locally-compact-implies-t2.md).
This [contradicts](../../../theorems/hyperconnected-t2-implies-subsingleton.md)
hyperconnectedness and the presence of two distinct points. $\blacksquare$
