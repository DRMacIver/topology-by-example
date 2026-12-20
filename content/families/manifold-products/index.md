---
name: Sphere products with manifolds from finite orders
parameters: 'a choice of $Y$ and a dimension $d=2$ or $3$'
conditions:
  - id: abelian
    statement: '$Y$ is $M(C)$, $T$, $M(C)\times T$ or $M(C)\times R$'
    lean: '(m.abelian = true)'
  - id: nonabelian
    statement: '$Y$ is none of $M(C)$, $T$, $M(C)\times T$ and $M(C)\times R$'
    lean: '(¬m.abelian = true)'
  - id: finite
    statement: '$Y$ is $M(I)$, $T$ or $M(I)\times T$'
    lean: '(m.finite = true)'
  - id: infinite
    statement: '$Y$ is none of $M(I)$, $T$ and $M(I)\times T$'
    lean: '(¬m.finite = true)'
  - id: free
    statement: '$Y$ is $M(H)$, $M(C)$, $T$, $M(H)\times T$ or $M(C)\times T$'
    lean: '(m.torsionFree = true)'
  - id: torsion
    statement: '$Y$ is $M(I)$, $M(W)$, $M(C\times I)$, $M(I)\times T$, $M(W)\times T$ or $M(C)\times R$'
    lean: '(¬m.torsionFree = true)'
  - id: trivial
    statement: '$Y$ is $M(I)$, $M(W)$, $M(H)$, $T$, $M(I)\times T$, $M(W)\times T$ or $M(H)\times T$'
    lean: '(m.first = true)'
  - id: nontrivial
    statement: '$Y$ is $M(C)$, $M(C\times I)$, $M(C)\times T$ or $M(C)\times R$'
    lean: '(¬m.first = true)'
  - id: integral
    statement: '$Y$ is $M(I)$, $M(W)$, $M(H)$, $M(C)$ or $M(C\times I)$'
    lean: '(m.homology = true)'
  - id: has-torsion
    statement: '$Y$ is $T$, $M(I)\times T$, $M(W)\times T$, $M(H)\times T$, $M(C)\times T$ or $M(C)\times R$'
    lean: '(¬m.homology = true)'
  - id: odd
    statement: '$d=3$'
    lean: '(odd = true)'
  - id: even
    statement: '$d=2$'
    lean: '(¬odd = true)'
lean:
  binders: '(m : TopologyByExample.ManifoldProducts.Model) (odd : Bool)'
  space: TopologyByExample.ManifoldProducts.Space m odd
  module: TopologyByExample.Spaces.CWManifoldProducts
forms:
  subject: a sphere product with a manifold from a finite order
---
## Definition

*The construction $M(P)$.* For a finite partially ordered set $P$, its
*order complex* has a vertex for each element of $P$ and a simplex for
each nonempty chain. Write $|P|$ for its geometric realisation.

Enlarge the underlying set of $P$ to a set $V$ by adjoining four new
elements if the cardinality of $P$ is odd and five if it is even. Thus
$N=\#V$ is odd. Let $K$ consist of the chains in $P$, including the
empty chain. Regard these as subsets of $V$, so none contains a new
element. The *Alexander dual* of $K$ on $V$ is
$$
K^*=\{B\subseteq V\mid V\setminus B\notin K\}.
$$
Form the partially ordered set
$$
\{(A,B)\in K\times K^*\mid A\ne\varnothing,\ B\ne\varnothing,\ A\cap B=\varnothing\}
$$
with inclusion in both coordinates. Write $M(P)$ for the geometric
realisation of its order complex.

*The icosahedral order $I$.* Use the order on $\{0,\ldots,76\}$
defining the [acyclic binary icosahedral complex](../../spaces/poincare-homology-sphere-minus-open-ball/index.md).
The following covers specify the labelling. The first two sets of
covers give polygons with ten and twenty-four edges.

* For $0\le j<10$, the point $10+j$ covers $j$ and $(j+1)\bmod 10$.
* For $0\le j<24$, the point $44+j$ covers $20+j$ and
  $20+((j+1)\bmod 24)$.

The remaining covers are given in the table. The minimal elements
are $0,\ldots,9$ and $20,\ldots,43$.

| Point | Immediate predecessors |
| --- | --- |
| 68 | 0, 2, 4, 6, 8, 20, 22, 24, 26, 28, 30, 32, 34, 36, 38, 40, 42 |
| 69 | 1, 3, 21, 23, 25, 29, 33, 37, 41 |
| 70 | 10, 12, 44, 46, 49, 53, 57, 61, 65, 68, 69 |
| 71 | 11, 13, 45, 47, 48, 52, 56, 60, 64, 68, 69 |
| 72 | 5, 7, 9, 27, 31, 35, 39, 43 |
| 73 | 15, 17, 19, 50, 54, 58, 62, 66, 68, 72 |
| 74 | 14, 16, 18, 51, 55, 59, 63, 67, 68, 72 |
| 75 | $10,\ldots,19$ |
| 76 | $44,\ldots,67$ |

*The orders $W$ and $H$.* Form $W$ by identifying the two copies
of the maximal element $76$ in two copies of $I$. Each copy retains
its order, and the other points in opposite copies are incomparable.
This is the order defining the
[wedge of two icosahedral complexes](../../spaces/wedge-two-acyclic-icosahedral-complexes/index.md).
Let $H$ be the order on $\{0,\ldots,83\}$ given by the
[cover table for the complex with Higman fundamental group](../../spaces/higman-order-complex/index.md).

*The orders $C$ and $C\times I$.* On $\{0,\ldots,8\}$ form $C$ by
taking the union of the two orders
$$
\{0,1\}<\{2,8\},\qquad \{3,4\}<\{5,6\}<\{7,8\}.
$$
Here every element of an earlier set is below every element of a
later one in the same order. There are no further strict comparisons.
The first order gives a four-edge circle. The second gives the
boundary of an octahedron, since its simplices choose at most one
vertex from each of three opposite pairs. Their order complexes meet
at vertex $8$. Give $C\times I$ the coordinatewise order.

*The order $D$.* Start with the nonempty faces of the simplicial
complex on $\{0,\ldots,5\}$ whose maximal faces are the triangles
$$
012,\quad013,\quad024,\quad134,\quad234,\quad
125,\quad035,\quad235,\quad045,\quad145.
$$
Here $012$ denotes $\{0,1,2\}$, and likewise for the other triples.
Order the faces by inclusion. Adjoin two incomparable points below
all of them to form $D$. The order complex of the original faces is
the barycentric subdivision of the
[triangulated projective plane](values/connected.md).
Each new point cones off this subdivision, so $|D|$ is its suspension.

*The products.* Put $T=M(D)$ and let $R$ be the
[real projective plane](../../spaces/real-projective-plane/index.md).
Take $Y$ from the following list.
$$
\begin{gathered}
M(I),\quad M(W),\quad M(H),\quad M(C\times I),\quad M(C),\quad T,\\
M(I)\times T,\quad M(W)\times T,\quad M(H)\times T,\quad
M(C)\times T,\quad M(C)\times R.
\end{gathered}
$$
Take $S^d$ to be the [two-sphere](../../spaces/sphere/index.md)
or [three-sphere](../../spaces/three-sphere/index.md) and form
$S^d\times Y$. Use the product topology throughout.
