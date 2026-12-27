---
name: Inducing maps with $F_\sigma$ range and Lindelöf $G_\delta$ modifications
kind: general
concerns: {properties: [lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_inducing
---
## Statement

Let $X$ carry the topology induced by $f:X\to Y$, where $f[X]$
is $F_\sigma$ in $Y$. If $Y$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md), then so does $X$.

## Proof

The range of $f$ is closed in $Y_\delta$ since its complement is
$G_\delta$ in $Y$. Hence it is Lindelöf. The modified map
[still induces the topology](gdelta-modification-inducing.md).
Write each member of an open cover of $X_\delta$ as the preimage
of an open set of $Y_\delta$. Countably many of these open sets
cover the range, so their preimages cover $X_\delta$. $\blacksquare$
