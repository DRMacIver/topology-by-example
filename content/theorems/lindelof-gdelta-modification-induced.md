---
name: Inducing surjections and Lindelöf $G_\delta$ modifications
kind: general
concerns: {properties: [lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.LindelofGDeltaModification.induced_iff
---
## Statement

Suppose $X$ carries the topology induced by a surjection
$f:X\to Y$. Then $X$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md) if and only if $Y$ does.

## Proof

One direction follows by taking a
[continuous image](lindelof-gdelta-modification-images.md).
For the other apply the [inducing map theorem](lindelof-gdelta-modification-inducing.md),
since the whole range is closed. $\blacksquare$
