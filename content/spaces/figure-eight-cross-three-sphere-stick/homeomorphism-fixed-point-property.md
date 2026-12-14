---
value: true
status: lean
lean: TopologyByExample.GraphManifoldSticks.ThreeSphere.hfpp
---
A *cut point* of a connected space is a point whose complement is not connected.
The product $X = G \times S^3$ of the figure-eight $G$ and the three-sphere has no
cut point. Indeed, for connected spaces $A$ and $B$ with more than one point each,
the complement of $(a_0, b_0)$ in $A \times B$ is the union of the connected slices
$\{a\} \times B$ with $a \ne a_0$ and $A \times \{b\}$ with $b \ne b_0$, and each
slice of the first kind meets each slice of the second kind, so the union is
connected.

Removing a point of $X$ other than $v$ from the whole space leaves a connected
subset of $X$ with the interval still attached at $v$, which is connected. The
point $v$ and the points of $(0,1)$ are cut points, and removing the free end $1$
leaves a connected set. So the cut points form the half-open interval $[0,1)$,
with $0 = v$.

A homeomorphism $h$ of the space maps cut points onto cut points, so it restricts
to a homeomorphism of $[0,1)$. Removing a point $t \in (0,1)$ disconnects $[0,1)$,
while removing $0$ does not, so $h(v) = v$. $\blacksquare$
