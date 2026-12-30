---
name: Compact tests recover the original sum
kind: general
concerns: {properties: [compact, kc-square]}
status: lean
lean: TopologyByExample.SectionSum.continuous_iff
---
## Statement

For a compactly generated space $D$ and a free ultrafilter $p$, a map
$D\to X(p,a)$ into [the marked sum](section-sum-density.md) is continuous
if and only if the same map into the ordinary sum $\mathbb N\times K$
is continuous.

## Proof

Continuity into the ordinary sum implies continuity into its coarsening.
Conversely, precompose a continuous map into $X(p,a)$ with any continuous
map into $D$ from a compact Hausdorff space. The composite has compact
image, so [the two topologies agree on its image](section-sum-compact.md).
Hence every such composite into the ordinary sum is continuous.
Compact generation gives the result. $\blacksquare$
