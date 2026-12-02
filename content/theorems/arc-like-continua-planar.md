---
name: Arc-like continua are planar
kind: general
status: lean
lean: TopologyByExample.ArcLike.HasIntervalMaps.exists_plane_embedding
references:
  - {source: nadler-continuum-theory, locator: "12.20, p. 248; 2.34–2.36, pp. 32–33"}
---
## Statement

Every [nondegenerate arc-like continuum](arc-like-fiber-diameter.md) admits
a closed topological embedding into $\mathbb R^2$.

## Proof

The [inverse-limit construction](arc-like-inverse-limit-characterization.md)
provides continuous maps $g_n:X\to I$ and $f_n:I\to I$ satisfying
$f_n\circ g_{n+1}=g_n$, with every fibre of $g_n$ having pairwise
distances less than $1/(n+1)$. Indeed, the limiting coordinate at stage
$n$ differs from its original approximation by at most $r_n$; equality
of two limiting coordinates would contradict the separation by more than
$2r_n$ for points at distance at least $1/(n+1)$.

Starting with the identity chart $H_0$ of the plane, recursively choose
ambient homeomorphisms $H_n$ and set $u_n(x)=H_n(g_n(x),0)$.
The fibres of $u_n$ are those of $g_n$. By
[uniform small-fibre control](compact-small-fibers-uniform-control.md),
choose $s_n>0$ such that
$$d_X(x,y)\ge1/(n+1)\quad\Longrightarrow\quad
\|u_n(x)-u_n(y)\|_\infty>2s_n.$$
The [plane-chart approximation](plane-chart-interval-approximation.md)
applied to $H_n$ and $f_n$ allows the next chart to be chosen so that
$$\|u_{n+1}(x)-u_n(x)\|_\infty
\le \frac{s_i}{2\cdot2^n}\qquad(i\le n,\ x\in X).$$
There are only finitely many bounds at each stage, and all have positive
right-hand sides.

The bound with $i=0$ makes $(u_n)$ uniformly Cauchy, giving a continuous
limit $u:X\to\mathbb R^2$. For every $i$, the geometric tail estimate
gives $\|u_i(x)-u(x)\|_\infty\le s_i$. If $x\ne y$, choose $i$ with
$1/(i+1)\le d_X(x,y)$. The images under $u_i$ are separated by more
than $2s_i$, so the two tail errors cannot make $u(x)$ and $u(y)$ equal.
Thus $u$ is injective. A continuous injection from a compact space into
the Hausdorff plane is a closed topological embedding. $\blacksquare$
