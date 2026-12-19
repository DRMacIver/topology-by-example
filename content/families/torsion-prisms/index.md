---
name: Prisms with torsion in homology and torsion-free fundamental group
parameters: 'a choice of $Y$ among four finite complexes and a choice of whether to attach an oscillating cylinder'
conditions:
  - id: single
    statement: '$Y$ is $K$ or $D$'
    lean: '(m = .klein ∨ m = .torus)'
  - id: product
    statement: '$Y$ is $K\times T$ or $K\times P$'
    lean: '(¬(m = .klein ∨ m = .torus))'
  - id: torus
    statement: '$Y$ is $D$'
    lean: '(m = .torus)'
  - id: klein
    statement: '$Y$ is $K$, $K\times T$ or $K\times P$'
    lean: '(m ≠ .torus)'
  - id: plane
    statement: '$Y$ is $K\times P$'
    lean: '(m = .plane)'
  - id: no-plane
    statement: '$Y$ is $K$, $D$ or $K\times T$'
    lean: '(m ≠ .plane)'
  - id: plain
    statement: 'there is no oscillating cylinder'
    lean: '(o = true)'
  - id: oscillating
    statement: 'one oscillating cylinder is attached'
    lean: '(¬o = true)'
lean:
  binders: '(m : TopologyByExample.TorsionPrisms.Model) (o : Bool)'
  space: TopologyByExample.TorsionPrisms.Space m o
  module: TopologyByExample.Spaces.CWTorsionPrisms
forms:
  subject: a prism with torsion in homology and torsion-free fundamental group
---
## Definition

For a finite partially ordered set $X$, write $|X|$ for the geometric
realisation of its *order complex*, the simplicial complex whose nonempty
simplices are the nonempty chains in $X$. Give products of orders the
coordinatewise order. Then $|X\times Y|$ triangulates $|X|\times |Y|$.
On a product of two simplices the maximal chains give the usual
triangulation by paths through the grid of vertices, increasing one
coordinate at each step. These triangulations agree on faces.

*Two circles.* Let $A$ be the face order of a circle with vertices $a_0,a_1$
and edges $b_0,b_1$, each above both vertices. Let $C$ have four vertices
$c_j$ and four edges $d_j$, with $c_j,c_{j+1}<d_j$ and indices modulo four.
The order map $p:C\to A$ reduces indices modulo two, sending $c_j$ to
$a_{j\bmod 2}$ and $d_j$ to $b_{j\bmod 2}$. On realisations it wraps the
four-edge circle twice around the two-edge circle.

*The Higman complex.* Take the order defining the
[four-block complex](../../spaces/higman-four-block-complex/index.md)
and reverse all comparisons to form $H$. Explicitly, before reversal
use a point $v$ and four copies of $C\times J$, indexed by $r\in\mathbb Z/4$,
where $J$ has order $0<1>2<3>4$. For each $r$ put $z_j=(r-1,c_0,j)$.
Use the following two maps.

| | $c_0$ | $d_0$ | $c_1$ | $d_1$ | $c_2$ | $d_2$ | $c_3$ | $d_3$ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $f_0$ | $v$ | $z_1$ | $z_2$ | $z_3$ | $v$ | $v$ | $v$ | $v$ |
| $f_4$ | $v$ | $z_1$ | $z_2$ | $z_3$ | $v$ | $z_1$ | $z_2$ | $z_3$ |

Adjoin $f_j(x)<(r,x,j)$ for $j=0,4$ and $x\in C$. Take the transitive
closure, then reverse the order. This leaves the chains unchanged as
sets. Using $r=1$, so $z_j=(0,c_0,j)$, define $i:A\to H$ by
$$
(i(a_0),i(a_1),i(b_0),i(b_1))=(z_1,z_3,z_2,v).
$$
Both $z_1$ and $z_3$ lie below both $z_2$ and $v$ in $H$. This picks out
the [generator circle $S_1$](../../spaces/higman-four-block-complex/abelian-fundamental-group.md).

*Double mapping cylinders.* For order maps $f:F\to X$ and $g:F\to Z$
let $M(f,g)$ be the disjoint union of $X,Z,F$ with their given orders.
The additional comparisons for $u\in F$ are
$$
x<u\ \Longleftrightarrow\ x\le f(u)\quad(x\in X),\qquad
z<u\ \Longleftrightarrow\ z\le g(u)\quad(z\in Z).
$$
The two targets are incomparable with each other. Monotonicity gives
transitivity.

The two subcomplexes on $X\sqcup F$ and $Z\sqcup F$ cover $|M(f,g)|$
and intersect in $|F|$. Each deformation retracts to its target.
For example, fixing $X$ and sending $u$ to $f(u)$ gives an order map
less than or equal to the identity. These two maps together give an
order map on the product with $\{0<1\}$, hence a homotopy fixing $|X|$.
On $|F|$ the two retractions induce $|f|$ and $|g|$.

Thus $|M(f,g)|$ has the homotopy type of the ordinary double mapping
cylinder obtained by attaching the two ends of $|F|\times[0,1]$ to
$|X|,|Z|$ by $|f|,|g|$. Indeed the two homotopies map the two halves
of this cylinder into the corresponding subcomplexes, agreeing by the
identity on the middle copy of $|F|$. Each half maps by a homotopy
equivalence since both sides retract to the same target. The gluing
lemma for homotopy equivalences applies since the middle copies are
subcomplexes.

*The Klein bottle attachment.* On $C\times A$ take the involution
which adds two to indices in $C$ and interchanges the two edges of $A$
while fixing its vertices. Let $B$ be the order of orbits, with two
orbits comparable in the indicated direction if they have representatives
in that order. This is the face order of the quotient of a torus by a
half-turn in the first circle and a reflection in the second. Each
closed product cell is disjoint from its translate, so the quotient
cells have the indicated face order. The quotient is a
[Klein bottle](../klein-theta-products/values/asph.md).
Define the section $s:A\to B$ of the projection induced by $p$ on the
first coordinate by
$$
s(a_j)=[c_j,a_0],\qquad s(b_j)=[d_j,a_0]\qquad(j=0,1).
$$
Set $K=|M(s,i)|$. This order has $16+161+4=181$ points.

*The torus attachment.* First form the order
$$
U=M(\mathrm{id}_C\times i,\ p\times\mathrm{id}_A)
$$
with common source $C\times A$ and targets $C\times H$ and $A\times A$.
Let $t:A\to U$ send $x$ to $(x,a_0)$ in the second target.
Set $D=|M(t,i)|$, using a fresh copy of $H$. This order has
$8\cdot161+16+32+161+4=1501$ points.

*The prisms.* Write $T$ for the
[suspension of the real projective plane](../../spaces/suspended-projective-plane/index.md)
and $P$ for the [complex projective plane](../../spaces/complex-projective-plane/index.md).
Take $Y$ to be $K$, $D$, $K\times T$ or $K\times P$.
Use the prism $Y\times I$, where $I=[0,1]$, either alone or with one
[oscillating mapping cylinder](../../spaces/oscillating-cylinder/index.md)
attached. For the attachment identify the left endpoint of the cylinder's
base with a vertex of a finite cell structure on the prism and use the
quotient topology.

## Description

All eight spaces have the [fixed-point property](values/fpp.md) and a
[torsion-free fundamental group](values/torsion-free.md). In $K$ the
attachment leaves [torsion in first homology](values/not-first.md).
In $D$ the first homology [vanishes](values/first.md), but the degree-two
cover produces [torsion in degree two](values/homology.md).

Each space deformation retracts to $Y$. If there is an oscillating
cylinder, lower its height to zero and contract its base to the gluing
point, fixing that point throughout. Then slide the prism to height
zero. The attachment changes the number of homeomorphism orbits from
[finite](values/orbits.md) to [infinite](values/not-orbits.md).
