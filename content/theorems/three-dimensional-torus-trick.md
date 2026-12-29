---
name: The torus trick in three dimensions with prescribed fixed lines
kind: general
concerns:
  properties: [metrizable, locally-compact]
status: lean
lean: TopologyByExample.FixedPointIndex.TorusTrick.lift_lines
---
## Statement

Give $\mathbb R^3$ the maximum norm and put $B_r=\{p:\|p\|<r\}$.
There is an $R>\pi$ with the following property. For each
$\varepsilon>0$ there is a $\delta>0$ such that every open embedding
$h:B_R\to\mathbb R^3$ with $\|h(p)-p\|<\delta$ extends from
$\overline B_{\pi/8}$ to a homeomorphism $H$ of $\mathbb R^3$ satisfying
$\|H(p)-p\|<\varepsilon$ everywhere.

Moreover the same $H$ has the following property for every
$|a|\le\pi/8$. If $h$ fixes the section of $B_R$ by the plane
$x=a$ pointwise, then $H$ fixes the whole line
$\{(a,y,0):y\in\mathbb R\}$ pointwise.

## Proof

*An annulus with a straight patch.* We first construct a local
homeomorphism $A:\mathbb R^2\to\mathbb R^2$ of period $2\pi$ in its
first variable. Put $c=e^{-\pi/2}/2$ and let $L$ agree with the
logarithm above $c$ and continue with slope one below $c$. For
$(t,v)\in\mathbb R^2$ write
$$
 u+iw=e^{v+it},\qquad \theta=\arctan\frac{w}{\max(c,u)},\qquad
 A(t,v)=(\theta,L(u)-\log\cos\theta).
$$
The exponential is a local homeomorphism. The remaining change of
coordinates maps the plane homeomorphically to
$(-\pi/2,\pi/2)\times\mathbb R$. Indeed the second coordinate
together with $\theta$ recovers $L(u)$, hence $u$ and then $w$.
If $|t|<\pi/3$ and $|v|<\pi/2$, then $u>c$ and $A(t,v)=(t,v)$.

*Three charts.* Reduce $x,y,z$ modulo $2\pi$ to $[-\pi,\pi)$.
Where $|z|<\pi/3$, define $F$ by
$$
 (b,d)=A(y,z),\qquad (p,q)=A(x,b),\qquad F(x,y,z)=(p,q,d).
$$
Use cyclic permutations of the inputs and outputs on the other
two regions. These formulas agree on overlaps. For instance, if
also $|x|<\pi/3$, the second band is straight since $|b|<\pi/2$,
and the formula gives $(x,b,d)$. The cyclic formula beginning
with $A(z,x)$ gives the same answer. Across a jump in either of
the other two representatives the periodicity of $A$ preserves
the chart. Thus $F$ is a periodic local homeomorphism on the union
of the three regions.

Let $C=(\pi,\pi,\pi)+2\pi\mathbb Z^3$. Outside the open cubes
of radius $3\pi/4$ about $C$ at least one reduced coordinate has
absolute value at most $\pi/4$. This closed exterior lies in the
domain of $F$. Its image is bounded by periodicity and compactness
on a period cube. Choose $R>\pi$ with the image inside $B_R$.
On $\overline B_{\pi/4}$ the map is the identity. On the entire
line $(a,y,0)$ for $|a|\le\pi/8$ its first coordinate is $a$.

*Lifting.* There is a common radius $\rho>0$ on which $F$ is
injective about every point of the closed exterior. Indeed cover
its part in a period cube by finitely many balls of half the radii
of injective charts and translate. For each sufficiently small
$\eta>0$ there is a uniform $\delta>0$ such that
$$
 B(F(p),\delta)\subseteq F(B(p,\eta))
$$
throughout the exterior. At one centre take a ball about its image
inside the image of the half-sized ball. Halving the target radius
then works for nearby centres, and the same finite cover argument
applies.

Take $3\eta<\rho$ and $\eta<\pi/32$. The ball $B(p,\eta)$ stays
in the chart union since $\pi/4+\pi/32<\pi/3$. There is a unique $g(p)$
within distance $\eta$ of $p$ with $F(g(p))=h(F(p))$. This lift
is injective. Equal lifts give equal images under $F$ by injectivity
of $h$, and the original points are within $2\eta$ of one another.
Near each point at distance greater than $25\pi/32$ from $C$,
the lift is a local homeomorphism. Indeed $g(p)$ is still in the
domain of a chart for $F$, and using its local inverse gives the
same lift nearby by continuity of the local formula and uniqueness.

*Filling.* Apply the
[simultaneous annular extension theorem](simultaneous-annular-extension.md)
with inner radius $13\pi/16$ and outer radius $7\pi/8$, taking
$\eta$ below the displacement bound required there for the given
$\varepsilon$. This gives $H$ agreeing with $g$ on the closed
exterior of the latter cubes. That exterior contains
$\overline B_{\pi/8}$, where both $p$ and $g(p)$ lie in the
identity patch of $F$. Hence $H=h$ there. It also contains all
the specified lines. Wherever $h$ fixes $F(p)$, uniqueness gives
$g(p)=p$, proving the line assertion. $\blacksquare$
