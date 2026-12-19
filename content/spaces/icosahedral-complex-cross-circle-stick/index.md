---
name: The product of the acyclic binary icosahedral 2-complex and the circle with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.MoreCWSticks.KCircle
  module: TopologyByExample.Spaces.MoreCWSticks
forms:
  subject: the product of the acyclic binary icosahedral 2-complex and the circle with an attached arc
---
## Definition

Let $K$ be the [acyclic binary icosahedral 2-complex](../poincare-homology-sphere-minus-open-ball/index.md). Form its product $Y = K \times S^1$ with the [circle](../circle/index.md). Choose a vertex $p$ of a finite CW structure on $Y$. Attach an arc at $p$ by taking the quotient $X$ of $Y \sqcup I$, where $I$ is the [closed unit interval](../unit-interval/index.md), identifying $0 \in I$ with $p$.

## Description

The homotopy that fixes $Y$ and sends $t \in I$ to $(1-s)t$ at time $s \in I$ is a deformation retraction of $X$ onto $Y$. Every homeomorphism of $X$ [fixes the attaching point](homeomorphism-fixed-point-property.md). The antipodal map of the circle gives a [continuous self-map of $X$ without a fixed point](fixed-point-property.md).
