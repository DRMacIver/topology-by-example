---
name: 'Second countability of regular extensions'
order: 20
when: [regular]
status: lean
lean: TopologyByExample.EscapingTraces.Data.second_iff
---
## Statement

The extension $Y$ is [second countable](../../../properties/second-countable.md)
if and only if $X$ is compact and second countable.

## Proof

*Sufficiency.* No index escapes from a compact space.
Thus $Y$ is just the [intermediate integer extension](core.md),
which [preserves second countability](../../moore-trace-extensions/results/reflection.md).

*Necessity.* Second countability [passes to subspaces](../../../theorems/subspace-second-countable.md).
A second countable $Y$ is [Lindelöf](../../../theorems/second-countable-implies-lindelof.md),
so [$X$ is compact](lindelof.md). $\blacksquare$
