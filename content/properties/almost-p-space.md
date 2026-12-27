---
name: Almost P-space
role: secondary
counted: false
lean: (TopologyByExample.AlmostPSpace X)
lean_invariant: TopologyByExample.AlmostPSpace.invariant
forms:
  adjective: an almost P-space
  predicate: is an almost P-space
  negation: is not an almost P-space
  plural: are almost P-spaces
  plural_negation: are not almost P-spaces
---
## Definition

A space is an **almost P-space** if every nonempty $G_\delta$ subset
has nonempty interior. A $G_\delta$ set is a countable intersection
of open sets.

## Motivation

Every [P-space](../theorems/p-space-implies-almost-p-space.md) is
an almost P-space. In an almost P-space the interior of each dense
$G_\delta$ set is dense, giving the
[Volterra property](../theorems/almost-p-space-implies-volterra.md).
At a point which is itself a $G_\delta$ set the condition forces
[isolation](../theorems/almost-p-space-gdelta-points-imply-discrete.md).
