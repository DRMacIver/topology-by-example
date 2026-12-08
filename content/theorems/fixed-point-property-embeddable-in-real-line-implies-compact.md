---
name: Subspaces of the real line with the fixed-point property are compact
kind: implication
hypotheses:
- fixed-point-property
- embeddable-in-real-line
conclusion: compact
status: lean
lean: TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact
---
## Statement

Every space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) and has the [fixed-point property](../properties/fixed-point-property.md) is [compact](../properties/compact.md).

## Proof

A space with the fixed-point property is nonempty and connected, so its image in $\mathbb{R}$ is a nonempty interval $J$. If $J$ is not compact, it is homeomorphic to $(0, 1)$ or $[0, 1)$, both of which admit fixed-point-free continuous self-maps. $\blacksquare$
