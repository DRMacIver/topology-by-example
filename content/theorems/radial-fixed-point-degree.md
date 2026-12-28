---
name: The direction map at a single expanding fixed point
kind: general
concerns: {properties: [cw-complex, compact, euler-characteristic-zero, fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.radial_degree_zero
---
## Statement

Let $X$ be a Hausdorff [compact](../properties/compact.md)
[CW-complex](../properties/cw-complex.md) with
[Euler characteristic zero](../properties/euler-characteristic-zero.md).
Let $e\colon\mathbb R^{n+1}\to X$ be an open embedding, $n\ge 1$,
and let $S$ be the unit sphere for the maximum norm. Suppose a continuous
map $f\colon X\to X$ is [homotopic](../glossary/homotopy-and-retract.md)
to the identity and has no fixed point other than $e(0)$. Suppose
that for some $\delta>0$ and continuous $\varphi\colon S\to S$ we have
$$
f(e(ru))=e(2r\varphi(u))
$$
for every $u\in S$ and $0\le r<\delta$. Then $\varphi$ induces zero on
$H_n(S;\mathbb Q)$.

## Proof

*Compactify the chart.* Write $Y=\mathbb R^{n+1}\cup\{\infty\}$
for the [one-point compactification](../operators/one-point-compactification.md),
a sphere of dimension $n+1$. Put $g(0)=0$ and define
$$
g(ru)=
\begin{cases}
2r\varphi(u) & 0<r\le 1,\\
2r\varphi(u)/(2-r) & 1<r<2,\\
\infty & r\ge 2.
\end{cases}
\qquad g(\infty)=\infty.
$$
The norm tends uniformly to infinity as $r$ increases to $2$.
Thus $g$ is continuous, and its only fixed points are $0$ and $\infty$.

*Compare the two maps.* Choose continuous $w\colon X\to\mathbb R^{n+1}$
and $v\colon Y\to\mathbb R^{n+1}$ with $w(e(x))=v(x)=x$ for
$\|x\|\le1$. Both spaces are [normal](compact-t2-implies-normal.md),
so coordinatewise Tietze extension from the closed balls gives such maps.
Regard $w$ also as a map $a\colon X\to Y$ and put $b=e\circ v$.
There is a map $p\colon X\times Y\to X$ with $p(x,a(x))=x$
everywhere and $p(x,y)=b(y)$ near $(e(0),0)$. Indeed, put
$$
p(e(t),y)=e\bigl((1-\lambda(t))t+\lambda(t)v(y)\bigr)
$$
on the closed unit ball, with $\lambda$ continuous, equal to $1$
near $0$ and $0$ on the boundary. Use the first projection elsewhere.

The [product is a CW-complex](product-cw-complex-locally-compact.md).
Write $i(x)=(x,a(x))$, $j(y)=(b(y),y)$ and let $q$ be the second
projection. The map $ifp$ fixes only $(e(0),0)$. The map $jgq$ fixes
that point and $j(\infty)$. Near the first point these maps agree
by the radial formula, and near the second $jgq$ is constant.
By [local additivity](lefschetz-local-additivity.md),
$$
L(jgq)=L(ifp)+L(\mathrm{const}_{j(\infty)}).
$$
Cyclicity of trace, $pi=\mathrm{id}$ and $qj=\mathrm{id}$ give
$L(g)=L(f)+1$. Here a constant map contributes $1$ in degree zero
and nothing in higher degrees. Since $L(f)=\chi(X)=0$, the Lefschetz
number of $g$ is $1$. The only other contribution besides degree zero
is the trace on the one-dimensional group $H_{n+1}(Y;\mathbb Q)$.
Thus $g_*$ is zero there.

*Pass to the direction map.* The open cover
$B(0,2),\,Y\setminus\{0\}$ maps under $g$ to the cover
$Y\setminus\{\infty\},\,Y\setminus\{0\}$. Each member of the first
cover is contractible, so its Mayer–Vietoris boundary onto the
$n$th homology of the intersection is surjective. By
[naturality](mayer-vietoris-boundary-naturality.md), $g$ induces
zero on $n$th homology between the intersections. Precompose this
restriction with the inclusion of $S$ and postcompose it with
radial projection to $S$. The result is $\varphi$, proving the
claim. $\blacksquare$
