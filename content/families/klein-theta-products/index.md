---
name: Products of a Klein bottle wedge with the theta graph
parameters: 'a choice of single attachment or prism and a choice of whether to use oscillating cylinders'
conditions:
  - id: plain
    statement: 'no oscillating cylinders are attached'
    lean: '(o = true)'
  - id: oscillating
    statement: 'at least one oscillating cylinder is attached'
    lean: '(¬o = true)'
  - id: single
    statement: 'there is a single attachment'
    lean: '(a = true)'
  - id: prism
    statement: 'the construction uses a prism'
    lean: '(¬a = true)'
lean:
  binders: '(o a : Bool)'
  space: TopologyByExample.KleinTheta.Space o a
  module: TopologyByExample.Spaces.KleinTheta
forms:
  subject: a modified product of a Klein bottle wedge with the theta graph
---
## Definition

Let $D$ be the order complex on $0,\ldots,18$ with these covers. Its
simplices are the chains. The unlisted elements are minimal.

| Point | Immediate predecessors |
| --- | --- |
| 4, 5 | 0, 1 |
| 6, 7 | 2, 3 |
| 8, 10 | 0, 2 |
| 9, 11 | 1, 3 |
| 12 | 4, 6, 8, 9 |
| 13 | 5, 7, 8, 9 |
| 14 | 5, 6, 10, 11 |
| 17 | 15, 16 |
| 18 | 4, 7, 10, 11, 15, 16 |

Write $\Theta$ for the [theta graph](../../spaces/theta-graph/index.md)
with vertices $p,q$. Put $Y=D\times\Theta$. Choose one of the following
four constructions, using the quotient topology for attachments.

* Attach an arc by an endpoint to $(v,p)$ for a vertex $v$ of $D$.
* Attach an [oscillating cylinder](../../spaces/oscillating-cylinder/index.md)
  by the left endpoint of its base to a vertex of $Y$.
* Take the prism $Y\times[0,1]$.
* Take that prism and attach two separate oscillating cylinders by the
  left endpoints of their bases to $(v,p,0)$ and $(v,q,1)$, with $v$ a
  vertex of a cell structure on $D$.

## Description

The subcomplex on $15,16,17,18$ is a circle. It meets the rest of the
complex only at $18$. The remaining summand is a triangulated Klein bottle,
as seen from its [double cover](values/asph.md).

Each modification deformation retracts to $Y$. Collapse the cylinders
vertically to their bases, contract any attached intervals to their gluing
points, then slide the prism to height zero if present. Consequently all
four spaces are [aspherical](values/asph.md) and have
[torsion in integral homology](values/homology.md).
