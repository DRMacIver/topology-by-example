---
name: 'Two-value tests for $\alpha_2$ in pointwise function spaces'
kind: general
concerns:
  properties: [alpha-4, alpha-2, pseudometrizable]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.two_of_tests
---
## Statement

Let $Z$ have a compatible [pseudometric](../properties/pseudometrizable.md)
and let $a,b\in Y$ with $b$ outside some neighbourhood of $a$.
Suppose that for every finite $k$, every pair $F,G:X\to Z^k$
of continuous maps and every $r>0$ there is a continuous $p:X\to Y$
with
$$
p(x)=a\quad\text{if }d(F(x),G(x))\le r,\qquad
p(x)=b\quad\text{if }d(F(x),G(x))\ge 2r,
$$
using the maximum pseudometric.

If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [$\alpha_4$](../properties/alpha-4.md), then $C_p(X,Z)$
has [$\alpha_2$](../properties/alpha-2.md).

## Proof

Suppose $f_{n,m}\to f$ pointwise as $m\to\infty$ for every $n$.
For each $n,m$ use the test $p_{n,m}$ comparing
$(f_{0,m},\ldots,f_{n,m})$ with $(f,\ldots,f)$ at radius $r_n=1/(n+1)$.
For fixed $n$ and $x$, $p_{n,m}(x)$ is eventually $a$. By the
[subsequence diagonal for $\alpha_4$](alpha-4-subsequence-diagonal.md),
there are strictly increasing $i(n)$ and indices $j(n)$ such that
$p_{i(n),j(n)}$ converges pointwise to the constant $a$.

At each $x$ these tests eventually avoid $b$. Since $i(n)\ge n$,
$$
d(f_{n,j(n)}(x), f(x)) < 2r_{i(n)}
$$
eventually, giving a full diagonal. This
[implies $\alpha_2$](alpha-2-of-sequence-diagonal.md). $\blacksquare$
