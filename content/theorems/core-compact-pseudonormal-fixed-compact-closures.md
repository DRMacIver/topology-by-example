---
name: 'Compact neighbourhood closures in pseudonormal core-compact spaces from the fixed-point property'
kind: implication
hypotheses: [pseudonormal, core-compact, fixed-point-property]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ClosedPointRetraction.pseudo_fixed
---
## Statement

Let $X$ be a space with the
[fixed-point property](../properties/fixed-point-property.md).
If $X$ is [pseudonormal](../properties/pseudonormal.md)
and [core-compact](../properties/core-compact.md), then it is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The fixed-point property gives every point a
[closed specialisation](fixed-point-property-closed-specialization.md).
Thus every singleton closure contains a countable closed class of
indistinguishable points. The [shrinking argument](countable-closed-classes-pseudonormal-core-compact.md)
applies. $\blacksquare$
