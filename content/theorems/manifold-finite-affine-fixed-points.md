---
name: An isotopy with finitely many affine fixed points in a single chart
kind: general
concerns: {properties: [compact, connected, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Sweep.finite_affine
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) metric space. Suppose
that for a fixed $m\ge3$ every point is the image of zero under
an open embedding of $E=\mathbb R^m\times\mathbb R$, called a
chart. Put $V=(-1,1)^m\times(0,1)$.

There are an isotopy $J_t$ of $X$ from the identity, a chart
$e$ and a finite set $S\subset V$ such that
$$
\operatorname{Fix}(J_1)=e(S),\qquad J_1(e(V))\subseteq e(E).
$$
For each $x\in S$ there is a linear map $A_x\colon E\to E$
with
$$
J_1(e(y))=e\bigl(x+A_x(y-x)\bigr)
$$
throughout some neighbourhood of $x$. The maps $J_t$ are
homeomorphisms and $J_t(z)$ and $J_t^{-1}(z)$ are continuous
in $(t,z)$.

## Proof

Use the [cylinder construction](manifold-fixed-cylinder.md)
to obtain an isotopy ending at $h$ and a compactly supported
coordinate model $H$ on $D=\overline V$. All fixed points
of $h$ lie in $e(V)$, so there is a positive lower bound
$\eta$ for $d(h(z),z)$ on its compact complement.

Apply the [cylinder sweep](cylinder-fixed-point-sweep.md)
to get a comparison $K$ supported in $D$ and an arbitrarily
small correction $L$ supported in the closed cube of radius
two. Extend both through $e$ by the identity, writing
$\widehat K,\widehat L$ for the extensions. We may take
$\widehat L$ to move points by less than $\eta$, by uniform
continuity of $e$ on that closed cube.

Each extension is isotopic to the identity. Conjugate the
coordinate map by dilations of factors increasing from zero
to one, starting with the identity. Both maps and inverses
have shrinking support as the factor tends to zero, and
throughout the isotopy the support stays in a compact part
of the chart.

Composing isotopies gives one ending at
$\widehat Lh\widehat K^{-1}$. Outside $e(V)$ the first change
$\widehat K^{-1}$ is the identity, including on the boundary
by continuity. The bound on $\widehat L$ then excludes fixed
points there. Throughout $D$ the coordinate expression is
$LHK^{-1}$ since $K$ preserves $D$. Its finitely many fixed
points in $D$ have affine neighbourhoods, as required.
$\blacksquare$
