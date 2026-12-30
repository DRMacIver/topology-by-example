---
name: Maps from compactly generated spaces
status: lean
lean: TopologyByExample.OmegaOneEventualSuccessors.continuous_iff
order: 2
---
## Statement

For a compactly generated space $D$, a map from $D$ into $X$ is continuous
if and only if it is continuous into the order topology on $\omega_1$.

## Proof

Continuity into the order topology implies continuity into $X$ by
coarsening. Conversely, precompose a continuous map into $X$ with any
continuous map from a compact Hausdorff space to $D$. The composite has
[bounded image](compact-traces.md), on which the order topology agrees
with the topology of $X$. The resulting maps into the order topology are
therefore continuous. Compact generation of $D$ gives the assertion. $\blacksquare$
