---
name: 'Winning both decreasing set games'
order: 9
status: lean
lean: TopologyByExample.DelayedRows.Construction.games
---
## Statement

SET has a winning strategy in both
[decreasing set games](../../../theorems/non-d-decreasing-set-games.md)
on $X_C^J$.

## Proof

The space is [Hausdorff](../values/t2.md) and
[not a D-space](../values/van-douwen-d-space.md). Apply the
[uncovered set strategy](../../../theorems/non-d-decreasing-set-games.md).
Thus SET can win even on a [regular](../values/zero-dimensional.md)
space whose countable power is hereditarily Lindelöf and for which
every finite power of every subspace is [Lindelöf](subpowers.md).
$\blacksquare$
