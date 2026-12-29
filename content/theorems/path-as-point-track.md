---
name: Realising a path as the track of a point
kind: general
concerns: {properties: [locally-n-euclidean, metrizable]}
status: lean
lean: TopologyByExample.FixedPointIndex.Tracks.lift_path
---
## Statement

Let $\beta:[0,1]\to X$ be a path in a metric space. Suppose
that each point on the path lies in the image of an open
embedding $\mathbb R^n\to X$, for a fixed $n$. Such an embedding
is called a *chart*.

There is an isotopy $G_t$ of $X$ starting at the identity
with $G_t(\beta(0))=\beta(t)$ for every $t$. Here an *isotopy*
is a family of homeomorphisms parametrised by $[0,1]$ for
which both $G_t(x)$ and $G_t^{-1}(x)$ are continuous in $(t,x)$.

## Proof

First consider two paths $u_t,v_t$ with the same starting
point, both written in one chart. Choose $r>0$ with
$\|u_t-v_t\|<r/2$ for all $t$. In the chart use
$$
 z\longmapsto z+\max\left(0,1-\frac{\|z-u_t\|}{r}\right)(v_t-u_t).
$$
The added term has Lipschitz constant at most $1/2$, so the
inverse equation has a unique solution by the contraction
principle. The uniform bound on the added term makes the
solutions bounded whenever the image points are bounded.
Thus for a converging sequence of parameters and image points,
every convergent subsequence of solutions has the unique
limiting solution as its limit. This gives joint continuity
of the inverses. The formula is the identity outside a common
compact set, so it extends by the identity to $X$. It sends
the first path to the second at each time, and is the identity
at any time when they coincide.

Write $\beta_a(t)=\beta(\min(t,a))$. For $b$ sufficiently
close to $a$, the portions of $\beta_a,\beta_b$ from
$t=\min(a,b)$ onwards lie in a chart at $\beta(a)$. Extend
these portions to the whole interval by their common value
at $\min(a,b)$ for earlier times. The preceding construction
then matches $\beta_a$ to $\beta_b$ since it acts trivially
during those earlier times.

The set of $a$ for which $\beta_a$ is the track of $\beta(0)$
under an isotopy from the identity is therefore open and closed.
Indeed compose that isotopy with the matching one, or use the
inverse matching in the opposite direction. The set contains
zero, so it contains one.
$\blacksquare$
