---
name: Blow-ups of connected sums with two odd-dimensional sphere factors
parameters: 'one of nine finite orders $P$ and a nonnegative integer $r$'
conditions:
  - id: suspension
    statement: '$P=D$'
    lean: '(k = .suspension)'
  - id: other
    statement: '$P\ne D$'
    lean: '(k ≠ .suspension)'
  - id: finite
    statement: '$P$ is $D$, $I$ or $D\times I$'
    lean: '(k.finite = true)'
  - id: infinite
    statement: '$P$ is $W$, $H$, $D\times W$, $D\times H$, $L$ or $L\times I$'
    lean: '(¬k.finite = true)'
  - id: free
    statement: '$P$ is $D$, $H$, $D\times H$ or $L$'
    lean: '(k.torsionFree = true)'
  - id: torsion
    statement: '$P$ is $I$, $W$, $D\times I$, $D\times W$ or $L\times I$'
    lean: '(¬k.torsionFree = true)'
  - id: trivial
    statement: '$P$ is $D$, $I$, $W$, $H$, $D\times I$, $D\times W$ or $D\times H$'
    lean: '(k.first = true)'
  - id: nontrivial
    statement: '$P$ is $L$ or $L\times I$'
    lean: '(¬k.first = true)'
  - id: integral
    statement: '$P$ is $I$, $W$ or $H$'
    lean: '(k.free = true)'
  - id: has-torsion
    statement: '$P$ is $D$, $D\times I$, $D\times W$, $D\times H$, $L$ or $L\times I$'
    lean: '(¬k.free = true)'
lean:
  binders: '(k : TopologyByExample.BlowUp.Examples.Model) (r : ℕ)'
  space: TopologyByExample.BlowUp.Examples.Handled.Space k r
  module: TopologyByExample.Spaces.BlowUp.BlowHandledExamples
forms:
  subject: a blow-up after adding a product of odd-dimensional spheres
---
## Definition

Use the nine finite orders
$$
D,\quad I,\quad W,\quad H,\quad
D\times I,\quad D\times W,\quad D\times H,\quad L,\quad L\times I
$$
from the [blow-ups around finite order complexes](../order-complex-blow-ups/index.md).
As there, $|P|$ denotes the realisation of the order complex of $P$.
For $r\ge0$ put
$$
d=4\bigl(\lfloor\#P/4\rfloor+2+r\bigr),\qquad n=d/2.
$$
Use the manifold of disjoint face pairs $M$ for $P$ in dimension $d$.
This is the construction for parameter $r+1$, with $d+3$ vertices
available. Choose a simplex of dimension $d$ in $M$.

Take the [connected sum](../../theorems/cw-connected-sum-decomposition.md)
$$
C=M\mathbin{\#}(S^{d-3}\times S^3)
$$
using this simplex and the top product cell of the spheres.
Parametrise the latter by the product of the disk quotient maps
collapsing the boundaries to the south poles. Match the all-ones
corner to a vertex of the simplex. In the joining cylinder use
the direction of this corner for the edge between the two ends.

Let $T$ be the [blow-up](../../theorems/blow-up-side.md) of $C$
in the [top cell of this cylinder](../../theorems/connected-sum-cylinder-ball.md).
Thus the centre is replaced by $\mathbb{CP}^{n-1}$.
The characteristic disk need only be injective on its interior.

## Description

This [compact](values/compact.md) [connected](values/connected.md)
[homogeneous](values/homogeneous.md) [manifold](values/manifold.md)
has the [fundamental group of $|P|$](results/fundamental-group.md).
The two new [homology generators](results/homology.md) lie in
distinct odd degrees, leaving [odd Euler characteristic](results/euler.md)
and each rational Betti number at most one. Consequently
[every homeomorphism fixes a point](values/homeomorphism-fixed.md).
At the same time a sphere survives as a retract, giving a
[continuous self-map with no fixed point](values/no-fixed.md).

For each $P$ the [homotopy types are distinct](results/parameter.md)
as $r$ varies.
