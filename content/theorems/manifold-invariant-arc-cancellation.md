---
name: Cancellation along a forward invariant arc
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property, fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.DirectionalCancellation.Forward.remove
---
## Statement

Let $X$ be a metric space, $f\colon X\to X$ continuous and
$e\colon \mathbb R\times\mathbb R^n\to X$ an open embedding.
Use coordinates $(s,v)$ and write
$$
f(e(s,v))=e(u,w)
$$
whenever the image is in the chart.

Suppose $f$ carries the axial segment $0\le s\le1$, $v=0$
into itself, moving every interior
point strictly to the right. Assume that near each endpoint
$$
v\ne0\ \Longrightarrow\ \|w\|<\|v\|,\qquad
v=0,\ s\notin[0,1]\ \Longrightarrow\ u<s.
$$
Taking limits from the left at each endpoint shows that both
endpoints are fixed. For instance the formulas $(2s,Tv)$ near $0$ and
$((1+s)/2,Sv)$ near $1$ give the two endpoint conditions if $\|T\|,\|S\|<1$.

In any open neighbourhood of the segment there is an isotopy
$J_t$ of $X$ starting at the identity and supported there such that
$$
\operatorname{Fix}(J_1\circ f)
=\operatorname{Fix}(f)\setminus\{e(0,0),e(1,0)\}.
$$
The final homeomorphism $J_1$ equals the identity near every
remaining fixed point.

## Proof

Extend the inverse coordinates from the image of the closed
ball of radius two about zero to a continuous map on $X$ by the
Tietze extension theorem. Let $b(s,v)$ be the transverse component
of the extended coordinates of $f(e(s,v))$. For $t\ge0$ put
$$
\nu(t)=t+\max_{0\le s\le1,\ \|v\|\le t}\|b(s,v)\|.
$$
This is continuous by scaling the closed unit ball and taking the
maximum over a fixed compact set. It increases strictly and
$\nu(0)=0$.

Near each point of the open segment the image lies inside the
coordinate ball, $0<s<1$ and $u>s$. Thus on these neighbourhoods
$\|w\|<\nu(\|v\|)$ for $v\ne0$. Choose $R>0$ so small that
$$
D=[-R,1+R]\times\{v:\|v\|\le R\}
$$
lies in the prescribed neighbourhood in coordinates, and every
point of $D$ satisfies either these conditions or the conditions
near the endpoints. This is possible by compactness. The only
fixed points in $e(D)$ are the two endpoints.

First expand transverse radii $t$ along each ray, keeping $s$
unchanged. For the expansion $A$ use
$$
a=\min\{R,s+R,1+R-s\},\qquad
t\longmapsto\max\{t,\min\{\nu(t),(t+a)/2\}\}.
$$
The formula increases strictly and fixes zero and all $t\ge a$.
Replacing $a$ by $\lambda a$ for $0\le\lambda\le1$ gives an
isotopy supported in $D$. Continuity at the axis follows from the
bound by $\nu(t)$. Joint continuity of the inverses follows by
restricting to the compact product of the time interval with $D$.

Next use a [shift along the first coordinate](vertical-isotopy-below-strip.md)
$H$ which preserves the transverse coordinates, moves no point
to the right and sends $(1,0)$ strictly to the left of $(0,0)$.
Take an increasing homeomorphism of the axis with these properties
which fixes the exterior of $[-R,1+R]$. Interpolate linearly with
the identity on parallel lines using weight
$\max\{0,1-2\|v\|/R\}$ for the homeomorphism. Multiplying this
weight by time gives an isotopy supported in $D$.

Compare $H(u,w)$ with $A(s,v)$ for $(s,v)\in D$. On the central
segment the shift sends the entire image strictly to the left
of zero. On the rest of the axis the image is already to the
left of its starting point. In either case equality is impossible.

For $v\ne0$ equality would require $\|w\|\ge\|v\|$, ruling out the
endpoint conditions. Hence $0<s<1$, $u>s$ and $\|w\|<\nu(\|v\|)$.
The shift must move the point, so $\|w\|<R/2$. Now $a=R$,
and both $\nu(\|v\|)$ and $(\|v\|+R)/2$ exceed $\|w\|$.
This contradicts equality of the transverse radii.

Extend the two isotopies by the identity outside $e(D)$ and take
their composite with final value $A^{-1}H$. The comparison excludes
all fixed points there, since any image returning to $e(D)$ under
the composite must already lie in $e(D)$. Off this compact set the
fixed points and their germs are unchanged. $\blacksquare$
