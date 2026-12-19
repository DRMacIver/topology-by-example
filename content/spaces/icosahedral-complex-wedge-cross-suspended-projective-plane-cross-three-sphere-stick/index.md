---
name: The product of the wedge of two acyclic binary icosahedral 2-complexes, the suspension of the real projective plane and the three-sphere with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.MoreCWSticks.WSP3
  module: TopologyByExample.Spaces.MoreCWSticks
forms:
  subject: the product of the wedge of two acyclic binary icosahedral 2-complexes, the suspension of the real projective plane and the three-sphere with an attached arc
---
## Definition

Let $W = K \vee K$ be the [wedge of two acyclic binary icosahedral 2-complexes](../wedge-two-acyclic-icosahedral-complexes/index.md). Form the product $Y = W \times \Sigma\mathbb{R}P^2 \times S^3$ with the [suspension of the real projective plane](../suspended-projective-plane/index.md) and the [three-sphere](../three-sphere/index.md). Choose a vertex $p$ of a finite CW structure on $Y$. Attach an arc at $p$ by taking the quotient $X$ of $Y \sqcup I$, where $I$ is the [closed unit interval](../unit-interval/index.md), identifying $0 \in I$ with $p$.

## Description

The homotopy that fixes $Y$ and sends $t \in I$ to $(1-s)t$ at time $s \in I$ is a deformation retraction of $X$ onto $Y$. Every homeomorphism of $X$ [fixes the attaching point](homeomorphism-fixed-point-property.md). The antipodal map of the three-sphere gives a [continuous self-map of $X$ without a fixed point](fixed-point-property.md).
