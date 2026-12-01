---
value: false
status: lean
lean: TopologyByExample.RefinedErdosInfinity.not_pseudocompactSpace
---
Suppose the refined space were pseudocompact. Composing any continuous real
function on the original space $X$ with the continuous identity from the
refinement would make that function bounded. Thus $X$ would be pseudocompact.

The original metric space is normal, so it would be
[limit point compact](../../theorems/normal-pseudocompact-implies-limit-point-compact.md),
and its Hausdorff property would then make it
[countably compact](../../theorems/t1-limit-point-compact-implies-countably-compact.md).
It is second countable and hence Lindelöf, so it would be
[compact](../../theorems/lindelof-countably-compact-implies-compact.md),
contrary to its [failure of σ-compactness](../complete-erdos-dispersion-space/sigma-compact.md).
$\blacksquare$
