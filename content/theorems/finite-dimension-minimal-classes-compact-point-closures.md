---
name: 'Compact singleton closures from minimal classes in finite dimension'
kind: general
concerns:
  properties: [finite-dimensional, compact, t0]
status: lean
lean: TopologyByExample.Escape.compact_point_of_minimal
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md).
Suppose each singleton closure contains a closed class of topologically
indistinguishable points. Then all singleton closures are compact.

## Proof

Pass to the [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
The quotient has the [same covering dimension bound](kolmogorov-quotient-finite-dimensional.md)
and the indicated closed classes give closed points in every singleton
closure. These closures are therefore
[compact](finite-dimensional-compact-point-closures.md).

The preimage of the closure of a quotient point is the closure of
any of its representatives. Every open set is the preimage of an open
set in the quotient, so compactness of these closures pulls back.
$\blacksquare$
