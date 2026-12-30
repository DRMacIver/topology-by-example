---
name: 'One map retaining all asymptotic distance bounds'
kind: general
concerns:
  properties: [compact, metrizable, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.select_metric_limit
---
## Statement

Let $f$ be a continuous self-map of a
[compact](../properties/compact.md) metric space $X$. For a sequence
$a$ of positive integers let $S=\operatorname{FS}(a)$ be the set of
[finite sums](idempotent-finite-sums.md) with distinct indices.
There is a self-map $g$ with the same fixed points as $f$ such that
$$
d(g(x),g(y))\le
\limsup_{\substack{n\to\infty\\ n\in S}}
d(f^{n+1}(x),f^{n+1}(y))
\qquad (x,y\in X).
$$
Every continuous map commuting with $f$ also commutes with $g$.

## Proof

Choose $g$ by the
[pointwise limit theorem](fixed-set-iterate-limit.md).
For fixed $x,y$ and any $r$ above the indicated upper limit, the
condition $d(h(x),h(y))\le r$ is closed in the topology of pointwise
convergence on self-maps $h$. All the indicated iterates satisfy
it for sufficiently large $n$, so $g$ satisfies it. Let $r$ decrease
to the upper limit. $\blacksquare$
