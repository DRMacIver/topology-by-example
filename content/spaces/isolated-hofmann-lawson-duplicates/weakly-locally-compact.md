---
value: false
status: lean
lean: TopologyByExample.IsolatedDuplicates.not_weaklyLocallyCompact
---
The base copy of $X$ is closed, since the added points are isolated,
and has its original topology, since $B(U,F)\cap X=U$. A compact
neighbourhood of any base point would give a compact neighbourhood
in $X$ by intersection.

But $X$ is [second countable](../hofmann-lawson-space/second-countable.md),
hence [Lindelöf](../../theorems/second-countable-implies-lindelof.md).
Weak local compactness would therefore imply
[σ-compactness](../../theorems/lindelof-weakly-locally-compact-implies-sigma-compact.md),
contrary to the [failure of σ-compactness in $X$](../hofmann-lawson-space/sigma-compact.md).
$\blacksquare$
