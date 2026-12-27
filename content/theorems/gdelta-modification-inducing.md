---
name: Inducing maps and $G_\delta$ modifications
kind: general
concerns: {operators: [gdelta-modification]}
status: lean
lean: TopologyByExample.GDeltaModification.inducing
---
## Statement

If $X$ carries the topology induced by $f:X\to Y$, then the
[$G_\delta$ modification](../operators/gdelta-modification.md) $X_\delta$ carries the topology induced
by $f:X_\delta\to Y_\delta$.

## Proof

The [modified map is continuous](gdelta-modification-maps.md).
Conversely, a basic open set of $X_\delta$ is an intersection
of countably many open sets of $X$. Each of these sets is the
preimage of an open set of $Y$. Intersecting the latter sets
gives an open set of $Y_\delta$ with the prescribed preimage. $\blacksquare$
