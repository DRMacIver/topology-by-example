---
name: 'No proper dense pseudocompact subspace'
order: 11
when: [hausdorff, first]
status: lean
lean: TopologyByExample.EscapingTraces.Data.minimal_dense
---
## Statement

Every dense [pseudocompact](../../../properties/pseudocompact.md)
subspace of $Y$ is $Y$ itself.

## Proof

The extension is [first countable](../values/first-countable.md)
and [Hausdorff](../values/t2.md) with a dense set of
[isolated points](isolated.md). Apply the
[dense subspace criterion](../../../theorems/escaping-trace-minimality.md),
using that a countable local base gives a sequence from any set
converging to each of its closure points. $\blacksquare$
