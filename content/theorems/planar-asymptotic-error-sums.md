---
name: 'Allowing asymptotic distance errors along finite sums'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_asymptotic_sums
---
## Statement

Let $f$ be a continuous self-map of a nonempty plane
[continuum](../properties/continuum-space.md) $K$ with
[connected](../properties/connected.md) complement.
Let $E:(0,1]\to(0,\infty)$ be nondecreasing with
$\int_0^1 t/E(t)\,dt=\infty$. Choose a sequence of positive
integers with [finite sums](idempotent-finite-sums.md) $S$.
Suppose for some $0<\varepsilon\le1$ and every $x,y\in K$ with
$0<d=|x-y|<\varepsilon$ that
$$
\limsup_{\substack{n\to\infty\\ n\in S}}
|f^{n+1}(x)-f^{n+1}(y)|\le d+E(d).
$$
Then $f$ has a fixed point.

## Proof

The [metric limit theorem](metric-iterate-limit.md) gives one
map $g:K\to K$ with exactly the same fixed points as $f$ and
$|g(x)-g(y)|\le d+E(d)$ for all the indicated pairs. By the
[integral criterion](planar-fixed-by-error-integral.md), $g$
has a fixed point. $\blacksquare$
