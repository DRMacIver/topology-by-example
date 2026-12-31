---
name: 'Combining countable bases of open components'
kind: general
concerns:
  properties: [open-components, second-countable, locally-countable-base]
status: lean
lean: TopologyByExample.LocalHomotopy.base_of_components
---
## Statement

If the [components are open](../properties/open-components.md) and each
is [second countable](../properties/second-countable.md), the space has a
[locally countable base](../properties/locally-countable-base.md).

## Proof

Choose one countable base of nonempty open sets in each component.
Their union is a base since the components are open. Each point has its
own component as a neighbourhood meeting only the members of the base
chosen there. $\blacksquare$
