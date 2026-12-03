---
value: false
status: lean
lean: TopologyByExample.RefinedErdosInfinity.not_pseudocompactSpace
---
Suppose the refined space were pseudocompact. Composing any continuous
real-valued function on $X$ (in the original topology) with the continuous
identity map from the refined space to $X$ would yield a continuous real-valued
function on the refined space, which would be bounded. Thus $X$ itself would be
pseudocompact.

Because $X$ is metrizable, it is normal and Hausdorff, so pseudocompactness
would make it
[limit point compact](../../theorems/normal-pseudocompact-implies-limit-point-compact.md)
and hence
[countably compact](../../theorems/t1-limit-point-compact-implies-countably-compact.md).
Since $X$ is also
[second countable](../complete-erdos-dispersion-space/second-countable.md) and
therefore Lindelöf, it would be
[compact](../../theorems/lindelof-countably-compact-implies-compact.md) and in
particular σ-compact, contradicting its
[failure of σ-compactness](../complete-erdos-dispersion-space/sigma-compact.md).
$\blacksquare$
