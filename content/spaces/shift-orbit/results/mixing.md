---
name: 'Difference sets of open sets are cofinite'
order: 5
status: lean
lean: TopologyByExample.ShiftOrbit.mixing
---
## Statement

For any nonempty open sets $U,V$ of $X$, the set
$$
V-U=\{b-a:a\in U,\ b\in V\}
$$
is cofinite in $\mathbb Z$.

## Proof

The ordinary shift action is mixing by the
[finite block argument](../../../theorems/prescribing-shift-orbits.md).
The [clopen lift preserves mixing](../../../theorems/shift-orbit-topology.md),
so $(U+k)\cap V$ is nonempty for all but finitely many $k$.
This is exactly the claimed difference set property. $\blacksquare$
