---
value: true
status: lean
lean: TopologyByExample.LayeredSquares.compactOpen
lean_proof: >-
  TopologyByExample.LayeredSquares.compactOpen
    (TopologyByExample.Cayley.Cyclic × TopologyByExample.Cayley.Triangle) 0
---
Use the two uniform cube coordinates and each individual coordinate
of the Hilbert cube. For any such projection $r$ the
[classification](finite-homeomorphism-group.md) gives
$$
 d(r(hx),r(hy))=d(r(x),r(y))
$$
for every homeomorphism $h$, using the metric of that coordinate.

*Composition.* Suppose $h_\alpha\to h$ in the compact-open topology
and $x_\alpha\to x$. Then $h_\alpha x\to hx$ by evaluation at a fixed
point. The displayed equality applied to $x_\alpha,x$ and $h_\alpha$
shows $h_\alpha x_\alpha\to hx$. Thus evaluation is jointly continuous.
Applying it twice gives joint continuity of $(g,h,x)\mapsto g(hx)$.

*Inversion.* Apply the equality to $h_\alpha^{-1}$ and the points
$x_\alpha,h_\alpha(h^{-1}x)$. Both points converge to $x$, so
$h_\alpha^{-1}x_\alpha\to h^{-1}x$. This proves joint continuity
of $(h,x)\mapsto h^{-1}x$.

Both joint continuity statements give continuity of the corresponding
operations in the compact-open topology by the tube lemma applied
to each compact test set. $\blacksquare$
