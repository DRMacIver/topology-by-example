---
name: The product of the wedge of two acyclic binary icosahedral 2-complexes, the suspension of the real projective plane and the complex projective plane with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.MoreCWSticks.WSP
  module: TopologyByExample.Spaces.MoreCWSticks
forms:
  subject: the product of the wedge of two acyclic binary icosahedral 2-complexes, the suspension of the real projective plane and the complex projective plane with an attached arc
---
## Definition

Let $W = K \vee K$ be the [wedge of two acyclic binary icosahedral 2-complexes](../wedge-two-acyclic-icosahedral-complexes/index.md). Form the product $Y = W \times \Sigma\mathbb{R}P^2 \times \mathbb{C}P^2$ with the [suspension of the real projective plane](../suspended-projective-plane/index.md) and the [complex projective plane](../complex-projective-plane/index.md). Choose a vertex $p$ of a finite CW structure on $Y$. Attach an arc at $p$ by taking the quotient $X$ of $Y \sqcup I$, where $I$ is the [closed unit interval](../unit-interval/index.md), identifying $0 \in I$ with $p$.

## Description

The homotopy that fixes $Y$ and sends $t \in I$ to $(1-s)t$ at time $s \in I$ is a deformation retraction of $X$ onto $Y$. Every continuous self-map of $X$ [has a fixed point](fixed-point-property.md). The [attaching point is fixed by every homeomorphism](homeomorphism-fixed-point-property.md), and the homeomorphism group has [finitely many orbits](finitely-many-orbits.md).
