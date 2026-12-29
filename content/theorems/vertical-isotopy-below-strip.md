---
name: Moving the upper edge of a strip below its lower edge
kind: general
status: lean
lean: TopologyByExample.FixedPointIndex.ChartStrip.vertical_drop
---
## Statement

In $E=\mathbb R\times\mathbb R\times\mathbb R^n$ write the
coordinates as $(s,z,w)$. Let $c\colon\mathbb R\to\mathbb R$ be
continuous and nonnegative on $[0,1]$. Put
$$
T=\{(s,z,0):0\le s\le1,\ 0\le z\le c(s)\}.
$$
In every open neighbourhood $U$ of $T$ there is an isotopy $F_t$
of $E$ from the identity fixing $E\setminus U$ pointwise such that
$$
F_1(s,z,w)=(s,h(s,z,w),w),\qquad h(s,z,w)\le z,
$$
and $h(s,c(s),0)<0$ for every $s\in[0,1]$. Each $F_t$ is a
homeomorphism, with $F_t(x)$ and $F_t^{-1}(x)$ continuous in $(t,x)$.

## Proof

Use the maximum norm. Take $\delta>0$ such that the closed
$\delta$-neighbourhood of $T$ lies in $U$, possible by compactness.

For a fixed $a\ge0$ define
$$
\begin{aligned}
l(z)&=\frac{\delta}{a+2\delta}(z+\delta)-\delta,\\
u(z)&=z+\frac{a+\delta}{\delta}\bigl(z-(a+\delta)\bigr),\\
v_a(z)&=\min\{z,\max\{l(z),u(z)\}\}.
\end{aligned}
$$
Both affine functions are strictly increasing, hence so is $v_a$.
The slope of $l$ is less than one and $l(-\delta)=-\delta$,
so $v_a(z)=z$ for $z\le-\delta$. The function $u$ gives the same
conclusion for $z\ge a+\delta$. Since $u(a)=-\delta$ and
$l(a)=-\delta^2/(a+2\delta)$, we have $v_a(a)<0$.

Clamp $s$ to $[0,1]$, obtaining $p(s)$, and put
$$
A(s)=c(p(s)),\qquad
\theta(s,w)=\max\left\{0,1-\frac{\max\{|s-p(s)|,\|w\|\}}{\delta}\right\}.
$$
Keep $s,w$ fixed and send $z$ to
$$
z+t\theta(s,w)(v_{A(s)}(z)-z).
$$
The weight is one along the upper edge, so the stated endpoint
inequality holds. A moving point lies within $\delta$ of $T$.
Indeed, replace $s$ by $p(s)$ and $w$ by zero, and clamp $z$ to
$[0,A(s)]$. Each change has size at most $\delta$.

The formula is continuous and strictly increasing on each line,
and fixes both tails of that line. Thus the map retaining $t$ as
an extra coordinate is a continuous bijection. It is the identity
outside a compact set, so its inverse is continuous. $\blacksquare$
