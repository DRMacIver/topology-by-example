---
name: Removing fixed points in a coordinate ball relative to the exterior
kind: general
concerns: {properties: [compact, cw-complex, fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.remove_fixed_set_relative
---
## Statement

Let $X$ be a Hausdorff [compact](../properties/compact.md)
[CW-complex](../properties/cw-complex.md). Let $e\colon\mathbb R^m\to X$
be an open embedding with $m\ge 2$. Use the maximum norm, write $B$
for the closed unit ball and put $U=e(\operatorname{int}B)$.

Suppose a continuous map $f\colon X\to X$ satisfies $f(e(x))=e(F(x))$
on $B$ for a continuous $F\colon\mathbb R^m\to\mathbb R^m$, and has
no fixed point on $e(\partial B)$. Suppose further that for every
[finitely additive assignment](lefschetz-finite-additivity.md) $I$,
$$
I(X\setminus U,f)=L(f).
$$
Then there is a continuous map $g$ homotopic to $f$, agreeing with
$f$ off $U$, taking $U$ into the chart and having no fixed point in $U$.

## Proof

*Concentrate the fixed points.* Write $D(x)=F(x)-x$ and set
$\varphi(u)=D(u)/\|D(u)\|$ for $u\in\partial B$. Use the
[radial replacement](cw-manifold-small-maps.md) on $B$ given by
$$
ru\longmapsto (1-t)rF(u)+2tr\varphi(u),
\qquad t=\min(1,2-2r).
$$
The result $f'$ agrees with $f$ on the boundary and outside, is
homotopic to $f$ by straight line interpolation inside the chart, and
has just one fixed point $p=e(0)$ in $U$. It agrees with $f$ near
each fixed point outside $U$ since none is on the boundary. Thus
$I(X\setminus U,f')=L(f)=L(f')$ and $I(\{p\},f')=0$ for every $I$.

*Compute the degree locally.* Use the sphere $Y$, self-map $h$ of $Y$
and graph embeddings $i,j$ of $X,Y$ into $X\times Y$ from the
[calculation for a radial fixed point](radial-fixed-point-degree.md),
with $h$ in the role of the compactified radial map. Write $a,b$
for the retractions to $X,Y$ respectively. Then $if'a$ and $jhb$
agree near $i(p)=j(0)$.

Take an additive assignment $J$ on the compact CW-complex $X\times Y$.
The formula $I(A,k)=J(i(A),ika)$ gives one on $X$. Indeed $ai$ is the
identity, so $ika$ fixes precisely the images of fixed points of $k$,
preserves agreement of germs there, and has Lefschetz number $L(k)$
by cyclicity of trace. Hence $jhb$ contributes zero at $j(0)$. Its
only other fixed point is $j(\infty)$, near which it is constant.
The contribution there is the Lefschetz number $1$ of a constant
map. Thus $L(h)=L(jhb)=1$. The same Mayer–Vietoris argument as in the
radial calculation gives $\varphi_*=0$ on $H_{m-1}(\partial B;\mathbb Q)$.

*Extend the displacement.* Take an
[extension](sphere-extension-zero-degree.md) $P\colon B\to\partial B$
of $\varphi$. Replace $F$ on $B$ by
$$
x\longmapsto x+(\|D(x)\|+1-\|x\|)P(x).
$$
The coefficient of $P(x)$ is positive everywhere and the boundary
values are unchanged, so the replacement gives the required map.
$\blacksquare$
