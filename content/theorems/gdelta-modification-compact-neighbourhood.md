---
name: Basic neighbourhoods of compact sets in $X_\delta$
kind: general
concerns: {operators: [gdelta-modification], properties: [compact, lindelof-gdelta-modification]}
status: lean
lean: TopologyByExample.GDeltaModification.compact_neighbourhood
---
## Statement

Suppose $K\subseteq X$ is [compact](../properties/compact.md)
and has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md). Each open set $U$ of $X_\delta$ containing
$K$ contains a $G_\delta$ set of $X$ containing $K$.

## Proof

Cover $K$ by basic open sets of $X_\delta$ lying in $U$.
Since the [induced topology](gdelta-modification-subspace.md)
on $K$ is that of $K_\delta$, countably many suffice.
Now [interpolate a single $G_\delta$ set](compact-gdelta-intermediate.md)
between $K$ and their union. $\blacksquare$
