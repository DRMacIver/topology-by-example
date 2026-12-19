---
name: Sphere products with infinite fundamental group and nonzero Euler characteristic
parameters: 'a complex $B$, a choice of prism or single attachment and a choice of whether to use oscillating cylinders'
conditions:
  - id: abelian
    statement: '$B$ is $L$, $L\times T$ or $M$'
    lean: '((TopologyByExample.InfiniteSphereProducts.Base.abelian b) = true)'
  - id: binary
    statement: '$B=L\vee K$'
    lean: '(¬(TopologyByExample.InfiniteSphereProducts.Base.abelian b) = true)'
  - id: cyclic
    statement: '$B$ is $L$ or $L\times T$'
    lean: '((TopologyByExample.InfiniteSphereProducts.Base.groupFree b) = true)'
  - id: with-torsion
    statement: '$B$ is $M$ or $L\vee K$'
    lean: '(¬(TopologyByExample.InfiniteSphereProducts.Base.groupFree b) = true)'
  - id: free-homology
    statement: '$B$ is $L$ or $L\vee K$'
    lean: '((TopologyByExample.InfiniteSphereProducts.Base.homologyFree b) = true)'
  - id: torsion-homology
    statement: '$B$ is $L\times T$ or $M$'
    lean: '(¬(TopologyByExample.InfiniteSphereProducts.Base.homologyFree b) = true)'
  - id: plain
    statement: 'no oscillating cylinder is attached'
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
  binders: '(b : TopologyByExample.InfiniteSphereProducts.Base) (o : Bool) (a : Bool)'
  space: TopologyByExample.InfiniteSphereProducts.Space b o a
  module: TopologyByExample.Spaces.InfiniteSphereProducts
forms:
  subject: a modified sphere product with infinite fundamental group and nonzero Euler characteristic
---
## Definition

Let $L=S^1\vee S^2$. One triangulation takes the order complexes of a
four-point circle and a six-point sphere, identifying a maximal vertex
of each. These two orders consist of two and three levels respectively,
each an incomparable pair, with every element below all elements of every
higher level. Let $T$ be the [suspended projective plane](../../spaces/suspended-projective-plane/index.md)
and $K$ the [acyclic binary icosahedral complex](../../spaces/poincare-homology-sphere-minus-open-ball/index.md).

Let $M$ be the geometric realisation of the order complex on $0,\ldots,27$
specified by these covers. Its simplices are the chains.

| Point | Immediate predecessors |
| --- | --- |
| 5 | 0, 1 |
| 6 | 0, 3 |
| 7 | 0, 3 |
| 8 | 1, 2 |
| 9 | 2, 3 |
| 10 | 2, 3 |
| 11 | 2, 4 |
| 12 | 2, 4 |
| 13 | 1, 4 |
| 14 | 1, 4 |
| 15 | 3, 4 |
| 16 | 3, 4 |
| 17 | 0, 1, 2 |
| 18 | 8, 12, 13 |
| 19 | 9, 11, 15 |
| 20 | 10, 11, 16 |
| 21 | 12, 14, 17 |
| 22 | 5, 6, 13, 15 |
| 23 | 5, 7, 14, 15 |
| 24 | 8, 9, 14, 16 |
| 25 | 6, 13, 16, 17 |
| 26 | 7, 14, 16, 17 |
| 27 | 10, 13, 15, 17 |

Take $B$ to be $L$, $L\times T$, $M$ or $L\vee K$, with the wedge formed at
vertices. Put $Y=B\times S^2$ and choose a vertex $v$ of a finite cell
structure on $Y$. Use one of the following four constructions.

* Identify $v$ with an endpoint of a closed interval.
* Identify $v$ with the left base endpoint of an [oscillating cylinder](../../spaces/oscillating-cylinder/index.md).
* Take the prism $Y\times[0,1]$.
* Take that prism and identify $(v,0)$ and $(v,1)$ with the left base endpoints
  of two separate oscillating cylinders.

Use the quotient topology for identifications.

## Description

Every space deformation retracts to $Y$. Shrink any arc to its attached endpoint.
Collapse each oscillating cylinder vertically onto its base, then along the
base to the marked endpoint. Finally project any prism to height zero.

The factors $L\times T$ and $L\vee K$ exhibit two different sources of torsion.
The first has [torsion in homology](values/not-homology.md) with
[torsion-free fundamental group](values/torsion-free.md).
The second has [torsion in the fundamental group](values/not-torsion-free.md)
with [torsion-free homology](values/homology.md).
