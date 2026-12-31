---
name: A supported extension along a straight axis in dimension three
kind: general
concerns: {properties: [metrizable]}
status: lean
lean: TopologyByExample.FixedPointIndex.Panel.extension
---
## Statement

Give $\mathbb R^3$ the maximum norm, put $A(s)=(s,0,0)$ and write
$B_r$ for the open ball of radius $r$ about zero. Put $\rho=\pi/8$.
There is an $R>\pi$ with the following property. For any
$0<d<c<\rho$ there is a $\delta>0$ such that every open embedding
$h:B_R\to\mathbb R^3$ satisfying
$$
 \|h(p)-p\|<\delta,\qquad
 h(x,y,z)=(x,y,z)\quad\text{for }d\le |x|\le\rho
$$
admits a homeomorphism $G$ of $\mathbb R^3$ with
$$
 G(p)=p\quad(\|p\|\ge c),\qquad
 G(A(s))=h(A(s))\quad(|s|\le\rho),\qquad
 G(A(s))=A(s)\quad(|s|\ge d).
$$

## Proof

Choose $R$ by the [torus trick with fixed lines](three-dimensional-torus-trick.md).
Take $d<a<c$, put $b=\rho-a$ and use the corresponding $\delta$ for
$\varepsilon=\min(a-d,b)$. This gives a homeomorphism $H$ of
$\mathbb R^3$ moving every point by less than $\varepsilon$ and
agreeing with $h$ on the closed ball of radius $\rho$. Moreover $H$
fixes $(x,y,0)$ whenever $d\le |x|\le \rho$, for every $y$.

For $v>0$ put $k_v(s)=s-\max(-v,\min(v,s))$. Bend the tails of
the axis by the homeomorphism
$$
 D(x,y,z)=\bigl(x-k_b(y+k_a(x)),\,y+k_a(x),\,z\bigr).
$$
This is a composition of two shears. Its inverse is Lipschitz
since the functions $k_v$ are Lipschitz. The map $D$ fixes the box
$|x|\le a$, $|y|\le b$ pointwise. If $|s|\le d$, both $A(s)$
and $H(A(s))$ are in that box and have norm at most $a$. If
$|s|\ge a$, the first coordinate of $D(A(s))$ has absolute value
$\min(|s|,a+b)$ and its last coordinate is zero. Thus $H$ fixes
that point. For $d\le |s|\le a$ both $H$ and $D$ fix $A(s)$.

The conjugate $D^{-1}HD$ has bounded displacement by the
Lipschitz bound. Apply [radial compactification](radial-compactification.md)
with inner radius $a$ and outer radius $c$. This gives $G$
equal to the conjugate on $A([-d,d])$ and to the identity outside
$B_c$. Each point $A(s)$ with $|s|\ge d$ stays fixed since its
entire outward ray was fixed by the conjugate. $\blacksquare$
