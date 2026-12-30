---
name: 'Maps from compactly generated spaces are continuous exactly when they are continuous into the order topology'
status: lean
lean: TopologyByExample.OmegaOneEventualSuccessors.continuous_iff
order: 2
---
## Statement

Let $X$ be the set $\omega_1$ with the [successor-tail topology](../index.md),
and let $D$ be a [compactly generated](../../../properties/k2-space.md) space.
A map $D\to X$ is continuous if and only if it is continuous into the order
topology on $\omega_1$.

## Proof

Continuity into the order topology implies continuity into $X$ by
coarsening. Conversely, precompose a continuous map into $X$ with any
continuous map from a compact Hausdorff space to $D$. The composite has
[bounded image](compact-traces.md), on which the order topology agrees
with the topology of $X$. The resulting maps into the order topology are
therefore continuous. Compact generation of $D$ gives the assertion. $\blacksquare$
