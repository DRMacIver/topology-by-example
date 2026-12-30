---
name: 'Connectedness detected by fixed points of maps with small distance errors'
kind: general
concerns:
  properties: [compact, connected, metrizable, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.small_error_iff_connected
---
## Statement

Let $K\subseteq\mathbb C$ be [compact](../properties/compact.md)
with [connected](../properties/connected.md) complement. Fix a
nondecreasing $E:(0,1]\to(0,\infty)$ such that
$$
\int_0^1\frac{t}{E(t)}\,dt=\infty.
$$
Then $K$ is nonempty and connected if and only if every map
$f:K\to K$ satisfying
$$
|f(x)-f(y)|\le |x-y|+E(|x-y|)
\quad\text{whenever}\quad 0<|x-y|<\varepsilon
$$
for some $0<\varepsilon\le1$ has a fixed point.

## Proof

For a nonempty connected $K$ this is the
[integral criterion](planar-fixed-by-error-integral.md).
In every other case there is a
[fixed-point-free map collapsing all sufficiently close pairs](disconnected-metric-locally-constant.md).
For such a map the left side vanishes on the pairs in question
once $\varepsilon$ is small enough. $\blacksquare$
