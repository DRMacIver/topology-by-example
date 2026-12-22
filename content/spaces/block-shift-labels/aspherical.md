---
value: true
status: lean
lean: TopologyByExample.BlockShiftLabels.aspherical
---
The [sheets](t0.md) give a covering $E\to X$. A compact subset
$K$ of $E$ is covered by finitely many label tests, each of
which [bounds the level and the possible labels](locally-compact.md).
Choose $M$ bounding all these levels and large enough that $D_M$
contains every ratio between any two of the resulting finitely
many labels together with $1$.

Apply the [block contraction](../block-alternating-labels/aspherical.md)
with this $M$. It erases blocks before $M+2$ and then replaces
the remaining blocks by $c(1)$ through a spare position. The
construction uses no group operation and introduces only the
identity label. The ratio bound at level $M+2$ therefore holds
throughout, so the inclusion of $K$ contracts in $E$.

Taking $K$ to be any pair of points gives path connectedness.
Taking images of spheres gives trivial homotopy groups in all
positive degrees, since a free contraction of a sphere map also
makes its based class trivial. The covering induces isomorphisms
in degrees at least two. $\blacksquare$
