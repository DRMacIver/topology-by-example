---
name: 'Analytic interpolation on finite tuples'
order: 43
status: lean
lean: TopologyByExample.JonesAdditive.Variation.exists_fitting
---
## Statement

Let $P$ be a finite set of marked inputs, $N\in\mathbb R$ and
$n\ge0$ an integer. There are $n$ functions $\psi_j$ of
[finite bound](analytic-increments.md), with both value and
derivative zero on $P$, having the following property. For every
tuple $z\in(-\infty,N]^n$ and every function $r\colon\mathbb R\to\mathbb R$
vanishing on $P$ there is a vector $t\in\mathbb R^n$ with
$$
\sum_{j=0}^{n-1} t_j\psi_j(z_i)=r(z_i)
$$
at every entry of the tuple.

## Proof

Take $w$ as in [marked interpolation](marked-interpolation.md)
and put
$$
\rho(x)=1-\frac1{1+(x-N-1)^2},\qquad
\psi_j(x)=w(x)\rho(x)^j.
$$
The factor $\rho$ has [finite bound](../../bernstein-colors/results/interpolation.md)
and is strictly decreasing for $x\le N$. Finite products retain a
finite bound, and the factor $w$ gives the two vanishing conditions.

At the distinct entries $x$ outside $P$, interpolate $r(x)/w(x)$
by a polynomial in $\rho(x)$. If there are $m>0$ such entries,
the Lagrange polynomial has degree at most $m-1<n$. Its coefficients,
padded with zeros, give $t$. Repeated entries impose the same
conditions and the marked ones are automatic. If there are no
unmarked entries take $t=0$. $\blacksquare$
