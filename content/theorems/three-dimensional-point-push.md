---
name: Straightening a lifted ray by moving its initial point
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.point_push
---
## Statement

In $\mathbb R^3$ with the maximum norm, let $0<2r<a<b$ and
let $l\colon\mathbb R\to\mathbb R$ be continuous and zero
outside $(a,b)$. Write
$$
 C(t)=(t,0,0),\qquad B(t)=(t,0,l(t)).
$$
Suppose $U$ is an open set containing $C([0,b])$, $B([0,b])$
and the closed ball of radius $3r/2$ about zero.

There is an isotopy $H_t$ from the identity supported in a
compact subset of $U$ such that $H_1$ fixes the closed ball
of radius $r$ pointwise and
$$
 H_1 B(s)=C(s)\qquad(s\ge0).
$$
The initial point may move during the isotopy.

## Proof

The shear $K(s,w,z)=(s,w,z+l(s))$ has bounded displacement.
It carries $C$ to $B$, fixes the closed $3r/2$-ball and fixes
the ray $C([b,\infty))$ pointwise.

[Compactify the shear radially](radial-compactification.md)
about $C(b)$ inside a ball with closure in $U$. The resulting
homeomorphism agrees with $K$ near $C(b)$, since both a point
and its image stay in the inner ball there. It fixes the whole
ray $C([b,\infty))$, since $K$ fixes all outward multiples on
that ray. Shrinking the support to the centre by homotheties
gives an isotopy $L_t$ from the identity ending at this local
homeomorphism. Choose $0<c<b$ so close to $b$ that $L_1$ and
$K$ agree both near $C(c)$ and on $C([c,\infty))$.

The open set $W=U\cap K^{-1}(U)$ contains $C([0,b])$ and the
closed $3r/2$-ball. Slide the origin to $C(c)$ within $W$.
For this take an increasing piecewise linear homeomorphism of
the axis sending zero to $c$ and fixing the exterior of
$(-\delta,b)$ for a small $\delta>0$. Interpolate with the
identity on parallel lines using a continuous transverse cutoff
equal to one at zero. Multiplying the cutoff by time gives
an isotopy $P_t$ supported in a thin closed tube inside $W$.
Every line map is increasing and onto. Joint continuity of
the inverses follows by restricting the time-preserving map
to the compact product of the time interval with the tube.

Next take a radial homeomorphism supported in the $3r/2$-ball
that shrinks the closed $r$-ball into the $P_1$-preimage of the
neighbourhood of agreement at $C(c)$. An increasing piecewise
linear change of radius suffices. As before, shrinking its
support gives an isotopy $D_t$ ending there.

Put $Q_t=P_t D_t$. The final map $Q_1$ takes the nonnegative axis
into $C([c,\infty))$, since $D_1$ preserves rays. Thus $L_1 Q_1$
and $KQ_1$ agree on the nonnegative axis and on the closed
$r$-ball. Set
$$
 H_t=Q_t^{-1} L_t^{-1} (K Q_t K^{-1}).
$$
The support of $Q_t$ lies in a compact subset of $W$, so the
conjugate also has compact support in $U$. On both sets of
agreement $H_1K$ is the identity. This proves the two required
conclusions. $\blacksquare$
