---
name: 'Closed compact neighbourhoods from open components and ultraparacompactness'
kind: implication
hypotheses: [open-components, ultraparacompact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.UltraparacompactSpace.relative_of_open
---
## Statement

Every [ultraparacompact](../properties/ultraparacompact.md) space with
[open components](../properties/open-components.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each component has a [least point in the specialisation preorder](ultraparacompact-least-points.md).
Every open cover of the component therefore contains a single member
covering it, namely any member containing that point. Components are
closed, so each is a closed compact neighbourhood of all its points. $\blacksquare$
