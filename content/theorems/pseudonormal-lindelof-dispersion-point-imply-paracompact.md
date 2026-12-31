---
name: 'Pseudonormal Lindelöf spaces with a dispersion point are paracompact'
kind: implication
hypotheses: [pseudonormal, has-dispersion-point, lindelof]
conclusion: paracompact
status: lean
lean: TopologyByExample.MinimalCompact.para_dispersion_point
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[Lindelöf](../properties/lindelof.md) space with a
[dispersion point](../properties/has-dispersion-point.md)
is [paracompact](../properties/paracompact.md).

## Proof

Each singleton closure contains a
[countable closed class](dispersion-point-small-closed-classes.md).
Apply the [paracompactness criterion](pseudonormal-small-closed-classes-paracompact.md). $\blacksquare$
