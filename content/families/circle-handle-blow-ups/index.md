---
name: Blow-ups of connected sums with a circle and sphere product
parameters: 'one of nine finite orders $P$ and a nonnegative integer $r$'
conditions:
  - id: suspension
    statement: '$P=D$'
    lean: '(k = .suspension)'
  - id: other
    statement: '$P\ne D$'
    lean: '(k ≠ .suspension)'
  - id: free
    statement: '$P$ is $D$, $H$, $D\times H$ or $L$'
    lean: '(k.torsionFree = true)'
  - id: torsion
    statement: '$P$ is $I$, $W$, $D\times I$, $D\times W$ or $L\times I$'
    lean: '(¬k.torsionFree = true)'
  - id: integral
    statement: '$P$ is $I$, $W$ or $H$'
    lean: '(k.free = true)'
  - id: has-torsion
    statement: '$P$ is $D$, $D\times I$, $D\times W$, $D\times H$, $L$ or $L\times I$'
    lean: '(¬k.free = true)'
lean:
  binders: '(k : TopologyByExample.BlowUp.Examples.Model) (r : ℕ)'
  space: TopologyByExample.BlowUp.Examples.CircleHandle.Space k r
  module: TopologyByExample.Spaces.BlowUp.BlowCircleExamples
forms:
  subject: a blow-up after adding a circle handle
---
## Definition

Choose one of the nine finite orders
$$
D,\quad I,\quad W,\quad H,\quad D\times I,\quad D\times W,\quad
D\times H,\quad L,\quad L\times I
$$
used for [blow-ups around finite order complexes](../order-complex-blow-ups/index.md).
Write $|P|$ for the realisation of the order complex of the chosen $P$.
For $r\ge0$ put
$$
d=4\bigl(\lfloor\#P/4\rfloor+1+r\bigr),\qquad n=d/2.
$$
Let $M$ be the corresponding manifold of disjoint face pairs
on $d+3$ vertices.

Use a top-dimensional simplex of $M$ and the top product cell
of $S^1\times S^{d-1}$ to form the
[connected sum](../../theorems/cw-connected-sum-decomposition.md)
$$
C=M\mathbin{\#}(S^1\times S^{d-1}).
$$
Use maximum-norm disks for the product of the sphere quotient maps
collapsing the two boundaries to the south poles. Parametrise the
simplex so that the all-ones corner maps to a vertex. Use that
direction for the edge of the joining cylinder.
Take $T$ to be the [blow-up](../../theorems/blow-up-side.md)
of the [marked cell of the cylinder](../../theorems/connected-sum-cylinder-ball.md),
replacing its centre by $\mathbb{CP}^{n-1}$.

## Description

The space $T$ is a [compact](values/compact.md)
[connected](values/connected.md) [homogeneous](values/homogeneous.md)
[manifold](values/manifold.md). Its [fundamental group](results/fundamental-group.md)
is obtained from that of $|P|$ by adjoining a free generator.
This contributes an infinite cyclic summand to
[first integral homology](results/first-homology.md).
The [rational Betti numbers](results/homology.md) are at most
one and the [Euler characteristic](results/euler.md) is odd.

Every [homeomorphism fixes a point](values/homeomorphism-fixed.md).
A circle retract gives a [continuous map without fixed points](values/no-fixed.md).
For a fixed $P$, changing $r$ changes the
[homotopy type](results/parameter.md).
