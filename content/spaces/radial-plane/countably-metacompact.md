---
value: false
status: lean
lean: TopologyByExample.RadialPlane.not_countablyMetacompactSpace
---
Enumerate all nonempty open rectangles $(a, b) \times (c, d) \subseteq \mathbb{R}^2$
with rational endpoints $a < b$ and $c < d$. By recursion, choose a point $p_n$
in the $n$-th rectangle so that its first coordinate differs from the first
coordinates of all previously chosen points $p_0, \dots, p_{n-1}$ and $p_n$ does
not lie on any line passing through two of those points. This is always possible:
first choose an $x$-coordinate in the horizontal interval of the rectangle
outside the finite set of previous first coordinates, and then choose a
$y$-coordinate in the vertical interval of the rectangle avoiding the finitely
many heights at which the vertical line through $x$ meets lines determined by
pairs of previous points. The resulting sequence $(p_n)_{n \in \mathbb{N}}$ is
injective, dense in the Euclidean plane, and has no three collinear points.

Every subset of $\{p_n : n \in \mathbb{N}\}$ meets each line in at most two
points, so it [is closed](results/finite-on-lines-closed-discrete.md) in the
radial plane. Thus $F_n = \{p_k : k \ge n\}$ defines a decreasing sequence of
closed sets in the radial plane with empty intersection. Each $F_n$ remains
dense in the Euclidean plane, being obtained from a Euclidean-dense set by
deleting finitely many points.

The identity map from the Euclidean plane $\mathbb{R}^2$ to the radial plane
[is continuous on every line](results/lines-continuous.md), and in particular on
every horizontal and vertical line, so
[the dense closed sequence obstruction](../../theorems/plane-dense-closed-sequence-not-countably-metacompact.md)
shows that the radial plane is not countably metacompact. $\blacksquare$
