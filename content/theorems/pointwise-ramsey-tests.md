---
name: 'Two-value tests for the Ramsey property in pointwise function spaces'
kind: general
concerns:
  properties: [alpha-4, alpha-3, pseudometrizable]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.ramsey_of_tests
---
## Statement

Let $Z$ have a compatible pseudometric. Let $a,b\in Y$ with $b$
outside some neighbourhood of $a$. Give each finite power $Z^k$ the
maximum pseudometric $d$. Suppose that for all continuous maps
$F,G:X\to Z^k$, with $k$ finite, and all $r>0$ there is a continuous
$p:X\to Y$ taking value $a$ where $d(F(x),G(x))\le r$ and value $b$
where $d(F(x),G(x))\ge 2r$. These are the
[two-value tests](pointwise-alpha-tests.md).
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [$\alpha_4$](../properties/alpha-4.md), then
$C_p(X,Z)$ has the [Ramsey property](bisequential-ramsey.md).

## Proof

Write $s_{i,j}\to y_i$ pointwise as $j\to\infty$ and $y_i\to f$
pointwise. For each $n,m$ apply the test with $r_n=1/(n+1)$
to the tuples
$$
 (s_{0,n+1+m},\ldots,s_{n,n+1+m}),\qquad (y_0,\ldots,y_n).
$$
For each fixed $n$ the tests $p_{n,m}$ converge pointwise to the
constant $a$. By the
[subsequence diagonal](alpha-4-subsequence-diagonal.md), choose
strictly increasing $i(t)$ and indices $j(t)$ such that
$p_{i(t),j(t)}$ converges pointwise to that constant.

Set $u_0=0$ and
$$
 u_{d+1}=i(u_d)+1+j(u_d).
$$
This sequence increases strictly since $i(t)\ge t$.
At each $x\in X$ the selected tests eventually avoid $b$.
Consequently, for all sufficiently large $d$ and every $c\le d$,
$$
 d_Z(s_{u_c,u_{d+1}}(x), y_{u_c}(x)) < 2r_{i(u_d)}.
$$
Indeed the tested tuple includes the row $u_c\le u_d\le i(u_d)$.
The bound tends to zero, and $y_{u_c}(x)$ tends to $f(x)$.
This proves convergence on the triangle with indices in
$\{u_c:c\in\mathbb N\}$ at each point $x$. For a basic pointwise
neighbourhood take the maximum of the finitely many thresholds
obtained this way. $\blacksquare$
