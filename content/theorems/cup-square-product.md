---
name: A product class testing all rational cup squares
kind: general
concerns: {properties: [path-connected, trivial-first-homology]}
status: lean
lean: TopologyByExample.CupPower.square_product
---
## Statement

Use rational homology throughout. Let $X$ be path connected with
$H_1(X)=0$, let $o\in X$ and $z\in H_2(X)$. There exists a class
$w\in H_4(X\times X)$ with the following property.

For every nonempty space $Y$ and continuous $g:X\times X\to Y$
such that $i(x)=g(x,o)$ and $j(x)=g(o,x)$ induce the same map on
$H_2(X)$, every linear functional $a:H_2(Y)\to\mathbb Q$ satisfies
$$
a^2(g_*w)=2a(i_*z)^2.
$$
Here $a^2$ is the [cup square](cup-powers-natural.md).

## Proof

Take $w=z\times z$. The Künneth decomposition in degree two has only
the two axis terms since $H_1(X)=0$ and $H_0(X)=\mathbb Q$. Hence
$g^*a$ is the sum of the pullbacks of $i^*a$ by the two projections.
Indeed its restrictions to both axes are $i^*a$.

Square this expression. Both pure squares evaluate to zero on $w$,
since either projection kills the product of two positive-dimensional
classes. Both mixed terms evaluate to $a(i_*z)^2$ by the cross-product
pairing. Their signs agree since the factors have even degree.
[Naturality](cup-powers-natural.md) identifies the resulting value
with $a^2(g_*w)$. $\blacksquare$
