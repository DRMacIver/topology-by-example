---
name: Only the vertex is fixed by every homeomorphism
status: lean
lean: TopologyByExample.ConeSquare.Higman.same_orbit
order: 4
---
## Statement

Two points of $X$ are in the same homeomorphism orbit precisely when
both are the vertex $v$ or both are distinct from $v$.

## Proof

Let $S$ be the [finite order](../../acyclic-higman-order/index.md)
defining $K$ and $P=P(S)$ the
[cubical cone](../../../theorems/hilbert-cube-order-cone.md).
In the [coordinate model](../metrizable.md), $X$ is the image of
$P\times Q$ by
$$
(x,q)\longmapsto (x,(\max_i x_i)q).
$$
This is a quotient map collapsing precisely $\{0\}\times Q$.
We show that any two points for which the same coordinate $x_a$
is positive are in one orbit.

Write $L=\{b\ne a:b\text{ is comparable to }a\}$.
The points of $P\times Q$ with all coordinates outside $L\cup\{a\}$
zero form the cylinder $D=I\times P(L)\times Q$, with first coordinate
$x_a$. This cylinder contains every point where $x_a>0$. Its base
$B=P(L)\times Q$ is homeomorphic to $Q$ by the cubical cone theorem.

In $D$, a homeomorphism fixing the bottom face pointwise can send
any one point off that face to any other. To see this, the union of
that face and either point is a
[Z-set](../../../theorems/hilbert-cube-z-set-approximation.md).
Indeed in $I\times Q$ one may push the interval slightly away from
zero and set a sufficiently late cube coordinate to a constant different
from the corresponding entry of the point. These maps approximate
the identity uniformly. The identity on the bottom face together
with the chosen map between the two isolated points of the respective
unions is a homeomorphism, so
[Z-set unknotting](../../../theorems/hilbert-cube-z-set-unknotting.md)
extends it over $D$.

Extend this homeomorphism by the identity on $x_a=0$. These are closed
pieces with common part the bottom face, so the extension and its inverse
are continuous. It fixes $\{0\}\times Q$ pointwise and descends to $X$.
This proves the claim.

Each point of $X\setminus\{v\}$ has some positive coordinate $x_a$.
Thus the orbits restricted to the punctured cone are open, and the
complement of each is open too. The punctured cone is
$(0,1]\times K\times Q$, path connected since
[$K$ is path connected](../../higman-order-complex/path-connected.md).
It is therefore contained in one orbit. If that orbit contained $v$ as
well, $X$ would be homogeneous, contrary to the
[two different punctures](../homogeneous.md). $\blacksquare$
