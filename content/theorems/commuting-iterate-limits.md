---
name: 'Replacing commuting maps by nonexpansive maps with the same fixed points'
kind: general
concerns:
  properties: [compact, metrizable, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.select_commuting_limits
---
## Statement

Let $(f_i)_{i\in I}$ be commuting continuous self-maps of a
[compact](../properties/compact.md) metric space $X$. For each $i$
choose a sequence of positive integers and let $S_i$ be its set of
[finite sums](idempotent-finite-sums.md) with distinct indices.
Suppose for all $i,x,y$ that
$$
\limsup_{\substack{n\to\infty\\ n\in S_i}}
 d(f_i^{n+1}(x),f_i^{n+1}(y))\le d(x,y).
$$
Then there are commuting maps $g_i:X\to X$ that are *nonexpansive*,
meaning $d(g_i(x),g_i(y))\le d(x,y)$ for all $x,y$, such that
$g_i$ and $f_i$ have precisely the same fixed points for each $i$.

## Proof

Use the [metric limit theorem](metric-iterate-limit.md) separately
for each $f_i$. It gives maps $g_i$ with the prescribed fixed
points and $d(g_i(x),g_i(y))\le d(x,y)$. In particular each $g_i$
is continuous.

Every $f_j$ commutes with $g_i$, since $f_j$ is continuous and
commutes with $f_i$. Thus $g_i$ is itself a continuous map
commuting with $f_j$. The same limit theorem for $f_j$ now shows
that $g_i$ commutes with $g_j$. $\blacksquare$
