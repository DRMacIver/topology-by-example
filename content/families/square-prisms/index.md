---
name: Prisms over aspherical complexes with a nonzero cup square
parameters: 'a choice of $Y$ among three finite complexes and a choice of whether to attach an oscillating cylinder'
conditions:
  - id: core
    statement: '$Y=Q$'
    lean: '(a = .plain)'
  - id: product
    statement: '$Y=Q\times K$ or $Q\times D$'
    lean: '(a ≠ .plain)'
  - id: klein
    statement: '$Y=Q\times K$'
    lean: '(a = .klein)'
  - id: no-klein
    statement: '$Y=Q$ or $Q\times D$'
    lean: '(a ≠ .klein)'
  - id: plain
    statement: 'there is no oscillating cylinder'
    lean: '(o = true)'
  - id: oscillating
    statement: 'one oscillating cylinder is attached'
    lean: '(¬o = true)'
lean:
  binders: '(a : TopologyByExample.CWSquarePrisms.Factor) (o : Bool)'
  space: TopologyByExample.CWSquarePrisms.Space a o
  module: TopologyByExample.Spaces.CWSquarePrisms
forms:
  subject: a prism over an aspherical complex with a nonzero cup square
---
## Definition

For a finite partially ordered set $F$, write $|F|$ for the geometric
realisation of the simplicial complex whose simplices are the nonempty
chains of $F$. Order products coordinatewise and leave elements of
different summands of a disjoint sum incomparable.

*Double cylinders.* For order maps $u:F\to X$ and $v:F\to Z$ form
$M(u,v)$ from the disjoint sum of $X,Z,F$ by adding just the comparisons
$$
x<w\ \Longleftrightarrow\ x\le u(w),\qquad
z<w\ \Longleftrightarrow\ z\le v(w)
\quad(x\in X,\ z\in Z,\ w\in F).
$$
These relations are transitive by monotonicity. The subcomplexes on
$X\sqcup F$ and $Z\sqcup F$ cover $|M(u,v)|$ and meet in $|F|$.
They [deformation retract to the two targets](../torsion-prisms/index.md),
taking $|F|$ to the targets by $|u|$ and $|v|$.

*The complex $B_2$.* Use the [orders defining $B_2$](../perfect-prisms/index.md).
The circle order $A$ has two vertices $a_0,a_1$ below both edges $e_0,e_1$.
Its half-turn $\rho$ interchanges the vertices and interchanges the edges.
Let $H$ be the reverse of the order defining the
[four-block Higman complex](../../spaces/higman-four-block-complex/index.md).
Use the [circle inclusion](../torsion-prisms/index.md) $i:A\to H$ sending
$a_0,a_1,e_0,e_1$ to $z_1,z_3,z_2,v$, respectively. Put
$$
B=M(i,i\circ\rho),\qquad B_2=|B|.
$$
Let $b$ be $a_0$ in the middle copy of $A$ in $B$.

*The complex $Q$.* Map $B\sqcup B$ to $B\times B$ by sending $x$ to
$(x,b)$ in the first copy and to $(b,x)$ in the second. Call this map
$f$, and let $g:B\sqcup B\to B$ be the identity on each copy.
Put $T=M(f,g)$. Define $\sigma:A\to T$ by sending $a_0$ to $(b,b)$ in
the first target, $a_1$ to $b$ in the second target, and $e_0,e_1$ to
$b$ in the first and second copies of the source respectively. Both
target points are below both source points. Collapsing each target and
each source copy to its corresponding element of $A$ gives an order map
left inverse to $\sigma$. With a fresh copy of $H$, put
$$
Q=|M(\sigma,i)|.
$$

*The prisms.* Let $K$ and $D$ be the
[Klein bottle attachment and the degree-two torus attachment](../torsion-prisms/index.md),
respectively. Take $Y$ to be $Q$, $Q\times K$ or $Q\times D$.
Use $Y\times I$, where $I=[0,1]$, either alone or with one
[oscillating mapping cylinder](../../spaces/oscillating-cylinder/index.md)
attached. Identify the left endpoint of its base with a vertex of a
cell structure on the prism and give the result the quotient topology.

## Description

The two coordinate copies of $B_2$ in $Q$ represent the
[same generator of second homology](values/homology.md). Consequently
a generator of the second rational cohomology group has
[nonzero cup square](values/fpp.md). All six complexes are
[aspherical](values/asph.md) and have the [fixed-point property](values/fpp.md).

Each space deformation retracts to $Y$. Lower the height of the attached
cylinder, if present, to zero and contract its base to the gluing point,
keeping that point fixed. Then slide the prism to height zero. The factor
$K$ introduces [torsion in first homology](values/not-first.md).
The factor $D$ introduces [torsion in second homology](values/not-homology.md)
while [first homology remains zero](values/first.md). The oscillating
cylinder changes the number of homeomorphism orbits from
[finite](values/orbits.md) to [infinite](values/not-orbits.md).
