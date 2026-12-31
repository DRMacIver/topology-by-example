---
name: Cancelling a source and a sink by an ordered motion of an arc
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.Radial.remove_of_ordered
---
## Statement

Let $X$ be a metric space, $f$ a homeomorphism of $X$ and
$e:\mathbb R\times\mathbb R^2\to X$ an open embedding. Write
$C(s)=e(s,0)$ for $s\in I=[0,1]$. Let $O$ be an open set containing
this arc. Suppose that in the chart $e$ the formulas for $f$ near
$C(0)$ and $C(1)$ are respectively
$$
 (s,y)\longmapsto(2s,2y),\qquad
 (s,y)\longmapsto\left(\frac{1+s}{2},\frac{y}{2}\right).
$$

Suppose $\beta_t$ is a family of arcs given by charts as in the
[ordered motion theorem](three-dimensional-ordered-arc.md), with
stationary ends, active positions in $O$ and all returns between
active positions strictly forward in time under $f$. Assume that
for each $s\in I$ there are $r,u\in I$ such that
$$
 f(C(s))=\beta_0(r),\qquad \beta_1(r)=C(u),\qquad
 0<s<1\ \Longrightarrow\ s<u.
$$

There is an isotopy $P_v$ of $X$ starting at the identity and
supported in $O$, with
$$
 \operatorname{Fix}(P_1\circ f)
 =\operatorname{Fix}(f)\setminus\{C(0),C(1)\}.
$$
The final homeomorphism $P_1$ is the identity in a neighbourhood
of every remaining fixed point.

## Proof

Take the isotopy $J_v$ from the ordered motion theorem. Then
$g=J_1\circ f$ has the same fixed points as $f$, and agrees with
$f$ near each by continuity. In particular both radial formulas
still hold. Moreover
$$
 g(C(s))=J_1(\beta_0(r))=\beta_1(r)=C(u).
$$
Thus $g$ preserves the arc and advances every interior point.
Apply [cancellation along the arc](three-dimensional-source-sink-cancellation.md)
to $g$ in $O$, obtaining a second isotopy $K_v$. The composition
$P_v=K_v\circ J_v$ has all the required properties. $\blacksquare$
