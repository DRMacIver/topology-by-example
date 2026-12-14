---
name: Product of the figure-eight and the three-sphere with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.GraphManifoldSticks.ThreeSphere.Stick"
  module: TopologyByExample.Spaces.CWGraphManifoldSticks
forms:
  subject: the product of the figure-eight and the three-sphere with an attached interval
---
## Definition

Let $X$ be the
[product of the figure-eight and the three-sphere](../figure-eight-cross-three-sphere/index.md),
and fix a point $v$ of $X$ that is a vertex of some finite CW structure on $X$.
The space is the union of $X$ and the closed unit interval $I$ with $0 \in I$
identified with $v$, carrying the quotient topology of $X \sqcup I$. Every
value on these pages holds whichever such vertex $v$ is used.

## Description

Contracting the interval to the vertex gives a deformation retraction onto
the product. Every [homeomorphism fixes the vertex](homeomorphism-fixed-point-property.md),
but there is a [continuous map without fixed points](fixed-point-property.md).
