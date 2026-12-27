---
name: 'Lindelöf interpolation in a core-compact space'
kind: general
concerns:
  properties: [core-compact, lindelof]
status: lean
lean: TopologyByExample.CoreCompactSpace.interpolate_lindelof
---
## Statement

In a [core-compact](../properties/core-compact.md) space, suppose
that $U$ is open and [$V\ll U$](way-below-countable-chain-lindelof.md).
There is an open [Lindelöf](../properties/lindelof.md) set $W$
with $V\ll W\ll U$.

## Proof

[Interpolate](way-below-interpolation.md) an open set $T$ with
$V\ll T\ll U$. Interpolate again to get $V\ll A_0\ll T$.
Continue, taking each $A_n$ open and $A_n\ll A_{n+1}\ll T$.
The [union of this chain](way-below-countable-chain-lindelof.md)
is a Lindelöf open set $W$. Since $A_0\subseteq W\subseteq T$,
we have $V\ll W\ll U$. $\blacksquare$
