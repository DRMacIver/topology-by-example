---
name: 'A homotopy unit from open components and ultraparacompactness'
kind: implication
hypotheses: [open-components, ultraparacompact, '~empty-space-property']
conclusion: h-space
status: lean
lean: TopologyByExample.UltraparacompactSpace.unit_of_open
---
## Statement

Every nonempty [ultraparacompact](../properties/ultraparacompact.md)
space with [open components](../properties/open-components.md)
admits an [H-space structure](../properties/h-space.md).

## Proof

Choose a component. It is clopen and has a
[least point in the specialisation preorder](ultraparacompact-least-points.md).
This point [serves as a homotopy unit](clopen-focal-point-implies-h-space.md). $\blacksquare$
