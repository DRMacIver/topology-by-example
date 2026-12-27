---
property: sigma-compact
value: false
when: [nonconstant-path]
status: lean
lean: TopologyByExample.OrdinalFunction.not_sigmaCompact
lean_proof: 'TopologyByExample.OrdinalFunction.not_sigmaCompact α G h_nonconstant_path'
---
The compact Hausdorff domain $K$ is completely regular. Since
$G$ admits a nonconstant path, $\sigma$-compactness would
[force $K$ to be discrete](../../../theorems/pointwise-function-space-sigma-compact-domain-discrete.md).
An infinite compact space cannot be discrete. $\blacksquare$
