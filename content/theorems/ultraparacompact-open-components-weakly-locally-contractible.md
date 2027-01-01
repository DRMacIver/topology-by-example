---
name: 'Contractible neighbourhoods from open components and ultraparacompactness'
kind: implication
hypotheses: [open-components, ultraparacompact]
conclusion: weakly-locally-contractible
status: lean
lean: TopologyByExample.UltraparacompactSpace.weak_of_open
---
## Statement

Every [ultraparacompact](../properties/ultraparacompact.md) space with
[open components](../properties/open-components.md)
is [weakly locally contractible](../properties/weakly-locally-contractible.md).

## Proof

Each component has a [least point in the specialisation preorder](ultraparacompact-least-points.md).
The identity of the component is [homotopic to the constant map](pointwise-specialisation-homotopy.md)
at this point. Thus the component is a contractible neighbourhood. $\blacksquare$
