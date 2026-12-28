---
name: The almost P property after adjoining two isolated points
kind: transfer
operator: two-open-points
clauses:
  - [result.almost-p-space]
status: lean
lean: TopologyByExample.TwoOpenPoints.almostP
---
## Statement

The [extension by two isolated points](../operators/two-open-points.md)
of any space is an [almost P-space](../properties/almost-p-space.md).

## Proof

Every nonempty $G_\delta$ set contains an isolated point. Indeed,
if it meets the original space, every open set in its defining
intersection contains both added points. $\blacksquare$
