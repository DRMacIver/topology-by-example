---
value: true
status: lean
lean: TopologyByExample.SphereManifolds.RealProjectivePlane.orbits
---
Write $X$ for the [product of the two-sphere and the real projective plane](../sphere-cross-rp2/index.md), $v$ for the attachment point, and identify the attached
interval with $I$, with $0 = v$. The set $X \setminus \{v\}$ is connected: writing $v = (a_0, b_0)$ in the product
$A \times B$, it is the union of the connected slices $\{a\} \times B$ with $a \ne a_0$
and $A \times \{b\}$ with $b \ne b_0$, each slice of the first kind meets each of the
second, and both factors are connected with more than one point.

Let $G$ be the group of homeomorphisms of $X$ fixing $v$; each extends by the
identity on $I$ to a homeomorphism of the whole space. The space $X$ is a manifold
of dimension at least two, so every point of $X \setminus \{v\}$ has a coordinate
ball neighbourhood missing $v$, and homeomorphisms of $X$ supported in such a ball
move its centre to any point of the open ball. Hence every orbit of $G$ meets
$X \setminus \{v\}$ in an open set; these sets partition the connected set
$X \setminus \{v\}$, so it lies in a single orbit. Homeomorphisms of $I$ fixing $0$ and
$1$, extended by the identity on $X$, act transitively on $(0,1)$.

So every point lies in the orbit of $v$, of a point of $X \setminus \{v\}$, of a
point of $(0,1)$, or of the free end $1$, and the space has at most four orbits.
$\blacksquare$
