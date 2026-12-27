---
name: Aspherical fixed-point wedges of Euler characteristic zero
parameters: 'an optional summand $P$ or $T$ and an optional oscillating cylinder'
conditions:
  - id: plane
    statement: '$P$ is added'
    lean: '(m = .plane)'
  - id: other
    statement: '$P$ is omitted'
    lean: '(m ≠ .plane)'
  - id: bare
    statement: 'neither $P$ nor $T$ is added'
    lean: '(m = .bare)'
  - id: torsion
    statement: '$P$ or $T$ is added'
    lean: '(m ≠ .bare)'
  - id: plain
    statement: 'the cylinder is omitted'
    lean: '(o = true)'
  - id: oscillating
    statement: 'the cylinder is attached'
    lean: '(¬o = true)'
lean:
  binders: '(m : TopologyByExample.AsphericalWedges.Choice) (o : Bool)'
  space: TopologyByExample.AsphericalWedges.Space m o
  module: TopologyByExample.Spaces.AsphericalWedges.Family
forms:
  subject: an aspherical fixed-point wedge of Euler characteristic zero
---
## Definition

For a finite order complex $Y$ let $K(Y)$ denote an aspherical order
complex with a comparison map $K(Y)\to Y$ as in the
[finite Kan–Thurston theorem](../../theorems/kan-thurston-finite-orders.md).
Choose one such replacement and one vertex of it for each of the
following spaces.

| Summand | Space to be replaced |
| --- | --- |
| $A$ | The [four-square complex](../../spaces/four-square-complex/index.md) |
| $B$ | The [suspension of the complex projective plane](../../spaces/suspended-complex-projective-plane/index.md) |
| $P$ | The [real projective plane](../../spaces/real-projective-plane/index.md) |
| $T$ | The [suspension of the real projective plane](../../spaces/suspended-projective-plane/index.md) |

The four-square complex is already an order complex. Use the order
triangulations of the [real](../../theorems/real-projective-plane-order-complex.md)
and [complex](../../theorems/complex-projective-plane-order-complex.md)
projective planes and the [suspension construction](../../theorems/order-complex-suspension.md)
for the other three spaces.

Form
$$
F=A\vee B\vee B\vee B\vee B
$$
by identifying the five chosen vertices to a single point $p$ and
giving the result the quotient topology. Take $F$, $F\vee P$ or
$F\vee T$, again joining the chosen vertex to $p$. Finally, one may
attach the [oscillating mapping cylinder](../../spaces/oscillating-cylinder/index.md)
$C$ by its left base endpoint at $p$. Write $Z$ for the resulting space.

## Description

Each $Z$ is a [compact](values/compact.md) [connected](values/connected.md)
[aspherical](values/aspherical.md) [CW complex](values/cw.md).
It has [Euler characteristic zero](values/euler.md), yet
[every continuous self-map fixes a point](values/fixed.md).

Its fundamental group is [infinite](values/infinite.md),
[nonabelian](values/nonabelian.md) and [torsion-free](values/torsion-free.md).
Adding $P$ gives [nonzero first homology](values/not-first.md).
Adding $T$ instead introduces [torsion](values/not-free.md) while
keeping [first homology trivial](values/first.md).
The optional cylinder changes the number of homeomorphism orbits from
[finite](values/orbits.md) to [infinite](values/infinite-orbits.md).
