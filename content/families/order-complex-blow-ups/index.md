---
name: Blow-ups around finite order complexes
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
  space: TopologyByExample.BlowUp.Examples.Space k r
  module: TopologyByExample.Spaces.BlowUp.BlowExamples
forms:
  subject: a blow-up around a finite order complex
---
## Definition

For a finite partially ordered set $P$, write $|P|$ for the geometric
realisation of its order complex. Its simplices are the nonempty chains
in $P$. Use the four orders $I,W,H,D$ in the
[construction of manifolds from finite orders](../manifold-products/index.md).
Their realisations are respectively the
[acyclic binary icosahedral complex](../../spaces/poincare-homology-sphere-minus-open-ball/index.md),
the [wedge of two copies of this complex](../../spaces/wedge-two-acyclic-icosahedral-complexes/index.md),
the [84-vertex complex with Higman fundamental group](../../spaces/higman-order-complex/index.md)
and the [suspension of the real projective plane](../manifold-products/values/connected.md).
Let $L$ be the 181-point order defining the
[Klein bottle attachment](../torsion-prisms/index.md), whose realisation
is denoted by $K$ there.
Give products of orders the coordinatewise order. Take $P$ from
$$
D,\quad I,\quad W,\quad H,\quad
D\times I,\quad D\times W,\quad D\times H,\quad L,\quad L\times I.
$$

*The manifold of pairs.* The following construction applies to any
nonempty finite order $P$ with path-connected realisation. Choose $r\ge0$ and put
$$
d=4\bigl(\lfloor \#P/4\rfloor+1+r\bigr),\qquad n=d/2.
$$
Enlarge $P$ to a vertex set $V$ of cardinality $d+3$ by adjoining
unused vertices. Let $K$ consist of the chains of $P$, including the
empty chain, viewed as subsets of $V$. Form the order of pairs
$(A,C)$ of disjoint nonempty subsets of $V$ such that
$$
A\in K,\qquad V\setminus C\notin K,
$$
ordered by inclusion in each coordinate. Let $M$ be the realisation
of this order.

*The blow-up.* Choose a [top-dimensional simplex](values/cw.md)
of $M$. Parametrise it by the closed unit ball of $\mathbb C^n$
with the maximum norm, using a homeomorphism $b$ taking the interior
to the open simplex $U$. In $M\times\mathbb{CP}^n$ take the subspace
$B$ consisting of the points
$$
(x,[1:0])\quad(x\notin U),\qquad
(b(tu),[t:(1-t)u])\quad(0\le t\le1,\ \|u\|=1).
$$
The projection to $M$ replaces the centre $b(0)$ by the hyperplane of
lines $[0:u]$, called the *exceptional divisor*. It is a
[homeomorphism away from that fibre](../../theorems/blow-up-down.md).

## Description

The space $B$ is a [compact](values/compact.md)
[connected](values/connected.md) [manifold](values/manifold.md)
of real dimension $d$. It has the
[rational homology](results/homology.md) of $\mathbb{CP}^n$
and [every continuous self-map has a fixed point](values/fixed.md).
Varying $r$ gives [distinct homotopy types](results/parameter.md).

The [fundamental group](results/fundamental-group.md) is that of $|P|$.
For instance $I$ and $D\times I$ both give the finite binary icosahedral
group. With $I$ the integral homology is
[torsion free](values/integral.md), whereas with $D\times I$ it
[has torsion](values/has-torsion.md).
