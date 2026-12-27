---
name: Focal points in the $G_\delta$ modification
kind: transfer
operator: gdelta-modification
rule: iff-all
property: has-focal-point
status: lean
lean: TopologyByExample.GDeltaModification.focal_iff
---
## Statement

The [$G_\delta$ modification](../operators/gdelta-modification.md) $X_\delta$ has a [focal point](../properties/has-focal-point.md) if and only if $X$ does.

## Proof

A point is focal if every point specializes to it, and modification
[preserves the specialization relation](gdelta-modification-specialization.md). $\blacksquare$
