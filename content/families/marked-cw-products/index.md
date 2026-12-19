---
name: Prisms and attachments on products of acyclic complexes
parameters: 'a product $Y$ and a choice of prism or attachment'
conditions:
  - id: binary
    statement: 'the first factor is $K$'
    lean: '((TopologyByExample.CWProducts.Model.invariants m).finite = true)'
  - id: higman
    statement: 'the first factor is $A$'
    lean: '(¬(TopologyByExample.CWProducts.Model.invariants m).finite = true)'
  - id: no-plane
    statement: '$R$ is absent as a factor'
    lean: '((TopologyByExample.CWProducts.Model.invariants m).first = true)'
  - id: real-plane
    statement: '$R$ occurs as a factor'
    lean: '(¬(TopologyByExample.CWProducts.Model.invariants m).first = true)'
  - id: no-torsion-factor
    statement: 'neither $R$ nor $T$ occurs'
    lean: '((TopologyByExample.CWProducts.Model.invariants m).free = true)'
  - id: torsion-factor
    statement: '$R$ or $T$ occurs'
    lean: '(¬(TopologyByExample.CWProducts.Model.invariants m).free = true)'
  - id: odd-sphere
    statement: '$S^3$ occurs'
    lean: '((TopologyByExample.CWProducts.Model.invariants m).zero = true)'
  - id: no-odd-sphere
    statement: '$S^3$ is absent'
    lean: '(¬(TopologyByExample.CWProducts.Model.invariants m).zero = true)'
  - id: short
    statement: 'there is no sphere or complex projective plane factor'
    lean: '((TopologyByExample.CWProducts.Model.invariants m).rational = true)'
  - id: extended
    statement: 'a sphere or complex projective plane occurs'
    lean: '(¬(TopologyByExample.CWProducts.Model.invariants m).rational = true)'
  - id: plain
    statement: 'no oscillating cylinder is attached'
    lean: '((TopologyByExample.CWProducts.Model.plain m) = true)'
  - id: oscillating
    statement: 'at least one oscillating cylinder is attached'
    lean: '(¬(TopologyByExample.CWProducts.Model.plain m) = true)'
  - id: marked
    statement: 'there is a single attachment or a prism without a sphere factor'
    lean: '((TopologyByExample.CWProducts.Model.fixedHomeos m) = true)'
  - id: moving
    statement: 'there is a prism with a sphere factor, with either two attachments or none'
    lean: '(¬(TopologyByExample.CWProducts.Model.fixedHomeos m) = true)'
  - id: sphere
    statement: 'a sphere occurs'
    lean: '((TopologyByExample.CWProducts.Model.spherical m) = true)'
  - id: no-sphere
    statement: 'neither sphere occurs'
    lean: '(¬(TopologyByExample.CWProducts.Model.spherical m) = true)'
lean:
  binders: '(m : TopologyByExample.CWProducts.Model)'
  space: TopologyByExample.CWProducts.Space m
  module: TopologyByExample.Spaces.HigmanProducts
forms:
  subject: a prism or attachment on a product of an acyclic complex with other finite complexes
---
## Definition

Let $A$ be the [acyclic complex with Higman fundamental group](../../spaces/higman-order-complex/index.md)
and $K$ the [acyclic binary icosahedral complex](../../spaces/poincare-homology-sphere-minus-open-ball/index.md).
Write $R$ for the [real projective plane](../../spaces/real-projective-plane/index.md),
$T$ for its [suspension](../../spaces/suspended-projective-plane/index.md) and $P$ for
the [complex projective plane](../../spaces/complex-projective-plane/index.md).
Choose $Y$ from the following products.

* Take $A$ or $A\times T$ and multiply by $S^2$, $S^3$ or $P$.
* Take $A\times T$, $K\times R$ or $K\times T$.

Choose a vertex $v$ of a finite cell structure on $Y$. A **single attachment**
identifies $v$ with the initial endpoint of an interval or the left endpoint of
the base of the [oscillating mapping cylinder](../../spaces/oscillating-cylinder/index.md).
The **prism** is $Y\times[0,1]$. For a **paired attachment** attach a copy of the
oscillating cylinder at each of $(v,0)$ and $(v,1)$ in the prism. Use quotient
topologies for all attachments.

For products with a sphere use any of the four constructions. For products with
$P$ use either single attachment. For the other three products use the prism
alone or a single oscillating cylinder.

## Description

Each construction deformation retracts to $Y$. Shrink a single arc linearly to its attaching point.
In a cylinder first decrease the
height to zero and then shrink the base interval to its left endpoint. In a prism
collapse the interval coordinate after retracting any attachments.

For a product with a sphere, the two choices of [orbit count](values/orbits.md)
and the two possibilities for [fixed points of homeomorphisms](values/hfpp.md)
are independent. All four spaces still admit a
[fixed-point-free continuous map](values/not-fpp.md).
