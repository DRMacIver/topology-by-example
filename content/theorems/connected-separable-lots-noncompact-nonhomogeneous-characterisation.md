---
name: Non-compact non-homogeneous connected separable linearly orderable spaces
kind: characterisation
hypotheses: [connected, separable, linearly-orderable, ~compact, ~homogeneous]
spaces: [half-open-interval]
status: lean
lean: TopologyByExample.Characterisations.connected_separable_lots_noncompact_nonhomogeneous
---
## Statement

Every [non-compact](../properties/compact.md), [non-homogeneous](../properties/homogeneous.md), [connected](../properties/connected.md), [separable](../properties/separable.md), [linearly orderable](../properties/linearly-orderable.md) space is homeomorphic to the [half-open interval](../spaces/half-open-interval/index.md).

## Proof

By the [classification of connected separable linearly orderable spaces](connected-separable-lots-characterisation.md), $X$ is homeomorphic to $\emptyset$, $\{\ast\}$, $[0, 1]$, $[0, 1)$, or $\mathbb{R}$. Non-compactness rules out $\emptyset$, $\{\ast\}$, and $[0, 1]$, while non-homogeneity rules out $\mathbb{R}$, leaving $X \cong [0, 1)$. $\blacksquare$
