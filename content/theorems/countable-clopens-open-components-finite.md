---
name: 'Counting the components when they are open'
kind: general
concerns:
  properties: [countably-many-clopen-sets, open-components]
status: lean
lean: TopologyByExample.CountablyManyClopenSets.finite_components
---
## Statement

If the [components are open](../properties/open-components.md)
and the space has [countably many clopen sets](../properties/countably-many-clopen-sets.md),
then there are only finitely many components.

## Proof

The map assigning each point its component is locally constant, so
[its range is finite](countable-clopens-locally-constant-finite.md). $\blacksquare$
