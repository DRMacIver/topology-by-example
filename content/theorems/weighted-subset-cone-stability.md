---
name: An added interval makes the interior of the spine stable
kind: general
concerns:
  properties: [compact, metrizable, totally-path-disconnected]
status: lean
lean: TopologyByExample.WeightedSubsetCone.stable_spine
---
## Statement

Let $C$ be a compact [totally path disconnected](../properties/totally-path-disconnected.md)
metric space with a point $p$. In its
[weighted subset cone](weighted-subset-cone.md) $X_m$ with $m<0$,
every interior point of the spine is *stable*. That is, for $m<t<1$
there is an $\varepsilon>0$ such that every continuous map
$f:X_m\to X_m$ with $d(x,f(x))<\varepsilon$ everywhere has $\sigma(t)$
in its image.

## Proof

Use the maximum metric in the coordinates of the cone. This suffices
since any two compatible metrics on a compact space are uniformly
equivalent. Choose
$$
0<\varepsilon<\min\{-m,t-m,(1-t)/2\}.
$$
Put $r=(1+t)/2$. The path $s\mapsto f(\sigma(s))$ for $m\le s\le r$
stays below the apex, since its height differs from $s$ by less
than $\varepsilon$. Its support varies continuously and is admissible
at the common height one. Thus the
[rigidity of the supports](weighted-sets-paths.md) makes it constant.

The starting height is negative, so the only
[admissible support containing $p$](weighted-sets-closed.md) there
is $\{p\}$. The whole path therefore lies on the spine. Its first
height is below $t$ and its last above $t$, so it passes through
$\sigma(t)$. $\blacksquare$
