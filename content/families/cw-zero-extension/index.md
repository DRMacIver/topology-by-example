---
name: Fixed-point wedges of Euler characteristic zero
parameters: 'a choice of a rationally acyclic summand $Y$, with an optional suspension and an optional oscillating cylinder'
conditions:
  - id: plane
    statement: '$Y=P$'
    lean: '(m = .plane)'
  - id: other
    statement: '$Y\ne P$'
    lean: '(m ≠ .plane)'
  - id: finite
    statement: '$Y$ is $P$, $D$ or $K$'
    lean: '(m = .plane ∨ m = .dihedral ∨ m = .icosahedral)'
  - id: infinite
    statement: '$Y$ is $W$, $H$ or $L$'
    lean: '(¬(m = .plane ∨ m = .dihedral ∨ m = .icosahedral))'
  - id: torsion-free
    statement: '$Y$ is $H$ or $L$'
    lean: '(m = .higman ∨ m = .klein)'
  - id: torsion
    statement: '$Y$ is $P$, $D$, $K$ or $W$'
    lean: '(¬(m = .higman ∨ m = .klein))'
  - id: acyclic
    statement: '$Y$ is $K$, $W$ or $H$'
    lean: '(m = .icosahedral ∨ m = .double ∨ m = .higman)'
  - id: nonacyclic
    statement: '$Y$ is $P$, $D$ or $L$'
    lean: '(¬(m = .icosahedral ∨ m = .double ∨ m = .higman))'
  - id: no-suspension
    statement: '$X=F$'
    lean: '(s = false)'
  - id: suspension
    statement: '$X=F\vee T$'
    lean: '(¬s = false)'
  - id: plain
    statement: 'the cylinder is omitted'
    lean: '(o = true)'
  - id: oscillating
    statement: 'the cylinder is attached'
    lean: '(¬o = true)'
lean:
  binders: '(m : TopologyByExample.CWZeroExtension.Model) (s o : Bool)'
  space: TopologyByExample.CWZeroExtension.Space m s o
  module: TopologyByExample.Spaces.CWZeroExtension
forms:
  subject: a fixed-point wedge of Euler characteristic zero
---
## Definition

Let $F$ be the [wedge of the four-square complex and four suspended complex projective planes](../../spaces/four-square-suspension-wedge/index.md).
Use its common vertex $p$ to form all further wedges, giving them the
quotient topology. For $X$ take either $F$ or the
[wedge $F\vee T$](../../spaces/four-square-torsion-wedge/index.md)
in which the lower pole of the
[suspended real projective plane](../../spaces/suspended-projective-plane/index.md)
$T$ is identified with $p$.

Choose $Y$ from the following six complexes, fixing a vertex $q$ in
each. For an order complex take a vertex of its simplicial structure.

| $Y$ | Complex |
| --- | --- |
| $P$ | The [real projective plane](../../spaces/real-projective-plane/index.md) |
| $D$ | The [bundle over $P$ with dihedral fundamental group](../../spaces/dihedral-projective-bundle/index.md) |
| $K$ | The [acyclic binary icosahedral two-complex](../../spaces/poincare-homology-sphere-minus-open-ball/index.md) |
| $W$ | The [wedge of two copies of $K$](../../spaces/wedge-two-acyclic-icosahedral-complexes/index.md) |
| $H$ | The [order complex with Higman fundamental group](../../spaces/higman-order-complex/index.md) on 84 vertices |
| $L$ | The [Klein bottle attachment](../torsion-prisms/index.md) denoted by $K$ there, on 181 vertices |

Identify $q$ with $p$ in the disjoint union of $X$ and $Y$.
For $Z$ take the resulting wedge $X\vee Y$ or attach to it the
[oscillating mapping cylinder](../../spaces/oscillating-cylinder/index.md)
$C$ by identifying the left endpoint of its base with $p$.

## Description

Every $Z$ is a [compact](values/compact.md) [connected](values/connected.md)
[CW complex](values/cw.md) of [Euler characteristic zero](values/euler.md).
Yet [every continuous self-map has a fixed point](values/fixed.md).

The summand $Y$ determines the [fundamental group](results/fundamental-group.md).
For $Y=K,W,H$ one can introduce [torsion in integral homology](values/suspension-torsion.md)
by adding $T$ while keeping [first homology trivial](values/first.md).
The cylinder changes the number of homeomorphism orbits
from [finite](values/orbits.md) to [infinite](values/infinite-orbits.md).
