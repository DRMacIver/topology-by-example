---
name: 'A basis of Lindelöf open sets in a core-compact space'
kind: general
concerns:
  properties: [core-compact, locally-lindelof]
status: lean
lean: TopologyByExample.CoreCompactSpace.lindelof_basis
---
## Statement

In a [core-compact](../properties/core-compact.md) space each
point $x$ of an open set $U$ lies in a [Lindelöf](../properties/lindelof.md)
open set $W$ with $W\ll U$.

## Proof

Choose an open set $V$ with $x\in V\ll U$. Use
[Lindelöf interpolation](way-below-lindelof-interpolation.md)
to get $V\ll W\ll U$. $\blacksquare$
