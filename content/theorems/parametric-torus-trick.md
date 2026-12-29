---
name: The torus trick for compact families in dimension three
kind: general
concerns:
  properties: [metrizable, locally-compact]
status: lean
lean: TopologyByExample.FixedPointIndex.TorusTrick.lift_family
---
## Statement

Fix a compact Hausdorff space $T$. Use the maximum norm in
$\mathbb R^3$ and write $B_r$ for the open ball about zero of radius
$r$. There exists $R>\pi$ with the following property. For every
$\varepsilon>0$ there is a $\delta>0$ such that every jointly
continuous family of open embeddings $h_t:B_R\to\mathbb R^3$,
$t\in T$, satisfying $\|h_t(x)-x\|<\delta$ admits a jointly continuous
family of homeomorphisms $H_t$ of $\mathbb R^3$ with
$$
\|H_t(x)-x\|<\varepsilon,\qquad
H_t|_{\overline B_{\pi/8}}=h_t|_{\overline B_{\pi/8}}.
$$

Moreover, for any $t\in T$ and $|a|\le\pi/8$, if $h_t$ fixes the
section of $B_R$ by the plane $x=a$ pointwise, then $H_t$ fixes
the whole line $\{(a,y,0):y\in\mathbb R\}$ pointwise.

## Proof

Use the periodic local homeomorphism $F$ in the
[three-dimensional torus trick](three-dimensional-torus-trick.md).
Let $C=(\pi,\pi,\pi)+2\pi\mathbb Z^3$ and let $S_r$ be the complement
of the open cubes of radius $r$ about $C$. On $S_{3\pi/4}$ there is a
common injectivity radius $\rho$ for $F$. The same construction
gives $R>\pi$ and, for any sufficiently small $\eta>0$, a $\delta>0$
such that each $h_t$ has a unique nearby lift satisfying
$$
 F(g_t(p))=h_t(F(p)),\qquad \|g_t(p)-p\|<\eta
 \quad(p\in S_{3\pi/4}).
$$
Take $3\eta<\rho$ and $\eta<\pi/32$. Each lift restricts to an
open embedding on the interior of $S_{25\pi/32}$.

Fix $t,p$ in this last region. A local inverse $v$ of $F$ near
$g_t(p)$ gives the continuous expression $v(h_u(F(q)))$ near
$(t,p)$. At $(t,p)$ the expression lies within distance $\eta$ of
$p$, hence nearby it lies within distance $\eta$ of $q$. Uniqueness
identifies it with $g_u(q)$ there. Thus the lifts vary jointly
continuously on a neighbourhood of $T\times S_{13\pi/16}$.

Take $\eta$ small enough for the
[parametric annular extension theorem](parametric-annular-extension.md)
with inner radius $13\pi/16$, outer radius $7\pi/8$ and displacement
bound $\varepsilon$. The resulting homeomorphisms agree with the lifts
on $S_{7\pi/8}$. This set contains both $\overline B_{\pi/8}$ and the
specified lines. On the central ball, $F$ is the identity at both
$p$ and $g_t(p)$. On the line with first coordinate $a$, the first
coordinate of $F(p)$ is $a$. If $h_t$ fixes that plane section,
uniqueness gives $g_t(p)=p$. $\blacksquare$
