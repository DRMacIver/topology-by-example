---
name: Cancelling a source and a sink along an invariant arc in dimension three
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.remove_axis
---
## Statement

Let $X$ be a metric space, $f$ a homeomorphism of $X$ and
$e\colon \mathbb R\times\mathbb R^2\to X$ an open embedding.
In these coordinates suppose $f$ carries the segment
$[0,1]\times\{0\}$ into itself, moving each interior point
strictly to the right. Suppose further that near the two ends
the formulas for $f$ are respectively
$$
(s,y)\longmapsto (2s,2y),\qquad
(s,y)\longmapsto \left(\frac{1+s}{2},\frac y2\right).
$$

In any open neighbourhood $O$ of the image of the segment there
is an isotopy $P_t$ starting at the identity and supported in $O$
such that
$$
\operatorname{Fix}(P_1\circ f)
=\operatorname{Fix}(f)\setminus\{e(0,0),e(1,0)\}.
$$
The final homeomorphism $P_1$ equals the identity near each
remaining fixed point.

## Proof

Use the maximum norm. Choose $0<r<1$ so small that the closed
$r$-ball about zero lies in the region of the doubling formula
and its image under $e$ lies in $O$.

In the transverse plane join $2I$ to $I/2$ by straight segments
through a quarter turn $R$. At each matrix $A=aI+bR$ of this
path the determinants $a^2+b^2$ and $(1-a)^2+b^2$ of $A$ and
$I-A$ are positive. Indeed $b$ vanishes only at the two scalar
endpoints. The [local change of linear part](manifold-affine-pair-removal.md)
therefore gives a homeomorphism $k$ of the plane, equal to the
identity off the open $r$-ball, such that
$$
2k(y)=y/2\quad\text{near zero},\qquad 2k(y)=y\implies y=0.
$$
Here one uses just the change of coordinates from that argument.
For a sufficiently short step from $A$ to $D$, precompose with
$y\mapsto y+\rho(\|y\|)(A^{-1}D-I)y$, where $\rho$ is one on
the inner half ball, decreases linearly to zero at the boundary
and vanishes outside. The perturbation has Lipschitz constant
at most $3\|A^{-1}D-I\|<1$. The new formula interpolates between
$Ay$ and $Dy$, so it has no nonzero fixed point. Take each
successive step inside the preceding ball of linearity.

Write $k_t(y)=t k(y/t)$ for $t>0$ and $k_0(y)=y$. This isotopy
fixes zero throughout. At time $t$ the map and its inverse are
supported in the ball of radius $tr$, giving continuity at time
zero. Take a continuous function $\lambda\colon\mathbb R\to[0,1]$
equal to one near zero and zero for $|s|\ge r$. The isotopy
$$
J_t(s,y)=(s,k_{t\lambda(s)}(y))
$$
fixes the axis and extends by the identity off the chart.

Set $g=J_1\circ f$. A fixed point in the closed $r$-ball must
satisfy $2s=s$, hence $s=0$. Now $k(2y)=y$ gives $2k(2y)=2y$,
forcing $y=0$. Conversely zero stays fixed. Outside the closed
ball the fixed points and their germs are unchanged.

Near zero the new formula is $(2s,y/2)$, and at the other end
the old formula still holds. Thus the transverse coordinate
contracts at both ends and points just beyond the two ends
on the axis move to the left. The axis still advances in its
interior. Apply [cancellation along a forward invariant arc](manifold-invariant-arc-cancellation.md)
to $g$ in $O$ and compose the resulting isotopy with $J_t$.
Both final maps are the identity near every surviving fixed
point. $\blacksquare$
