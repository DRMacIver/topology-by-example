---
name: 'A coarser metric topology gives Dieudonné completeness'
kind: implication
hypotheses: [submetrizable, tychonoff-space]
conclusion: dieudonne-complete
status: lean
lean: TopologyByExample.PiReal4.submetric_dieudonne
cross_ids:
  pi-base: [T000923]
---
## Statement

Every submetrizable Tychonoff space is Dieudonné complete.

## Proof

Let $f:X\to M$ be a continuous injection into a metrizable space.
Embed $X$ in $M\times\mathbb R^{C(X,\mathbb R)}$ by adjoining $f$
to the evaluation embedding. The product admits a complete uniformity,
since $M$ is paracompact Hausdorff and the real line is complete.

Take an ultrafilter on $X$ whose image converges to $(y,z)$. Every
continuous real function has a limit along it. For any continuous map
$g$ into a metric space converging along this ultrafilter, the limit
belongs to the range of $g$. Otherwise the reciprocal distance from
$g$ to the limit is a continuous real function without a finite limit.

Applying this observation to $f$ gives $y=f(x)$ for some $x$.
Applying it to $(f,h)$ for each continuous real function $h$ gives
$z(h)=h(x)$ by injectivity of $f$. Thus the embedded image is closed,
and the induced uniformity is complete.
$\blacksquare$
