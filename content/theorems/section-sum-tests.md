---
name: 'Maps from compactly generated spaces into a marked sum of a free ultrafilter are continuous exactly when they are continuous into the ordinary sum'
kind: general
concerns: {properties: [compact, kc-square]}
status: lean
lean: TopologyByExample.SectionSum.continuous_iff
---
## Statement

Let $p$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md) on
$\mathbb N$, let $X(p,a)$ be a [marked sum](section-sum-density.md) of
copies of a space $K$, and let $D$ be a
[compactly generated](../properties/k2-space.md) space. A map $D\to X(p,a)$
is continuous if and only if it is continuous as a map into the ordinary sum
$\mathbb N\times K$.

## Proof

Continuity into the ordinary sum implies continuity into its coarsening.
Conversely, precompose a continuous map into $X(p,a)$ with any continuous
map into $D$ from a compact Hausdorff space. The composite has compact
image, so [the two topologies agree on its image](section-sum-compact.md).
Hence every such composite into the ordinary sum is continuous.
Compact generation gives the result. $\blacksquare$
