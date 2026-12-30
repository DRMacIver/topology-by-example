---
name: Every subspace is shrinking under CH
status: lean
lean: TopologyByExample.UltrafilterRows.hereditary_shrinking
axioms: [ch]
order: 70
---
## Statement

Under [CH](../../../axioms/ch.md) every subspace of the refinement
is [shrinking](../../../properties/shrinking.md).

## Proof

The [extra rows](closures.md) give countable closure differences.
[Local countability](../locally-countable.md) gives countable
tightness and [submetrizability](../submetrizable.md) gives the
Hausdorff property. Apply the
[hereditary shrinking criterion](../../../theorems/countable-closure-difference-shrinking.md)
using the [cardinality bound](../cardinality-c.md). $\blacksquare$
