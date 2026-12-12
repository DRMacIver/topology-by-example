---
name: An Alexandroff duplicate is T₀ iff the space is
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.AlexandroffDuplicate.t0Space_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

The inner copy is homeomorphic to $X$, so the condition is necessary.
Conversely, an outer singleton distinguishes its point from every other
point. For two distinct inner points, take the preimage under the projection
of an open set distinguishing the two points of $X$. $\blacksquare$
