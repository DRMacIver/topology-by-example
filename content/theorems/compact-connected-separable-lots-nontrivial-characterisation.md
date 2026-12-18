---
name: Nontrivial compact connected separable linearly orderable spaces
kind: characterisation
hypotheses: [compact, connected, separable, linearly-orderable, ~subsingleton]
spaces: [unit-interval]
status: lean
lean: TopologyByExample.Characterisations.compact_connected_separable_lots_nontrivial
---
## Statement

Every [nontrivial](../properties/subsingleton.md), [compact](../properties/compact.md), [connected](../properties/connected.md), [separable](../properties/separable.md), [linearly orderable](../properties/linearly-orderable.md) space is homeomorphic to the [unit interval](../spaces/unit-interval/index.md).

## Proof

By the [classification of connected separable linearly orderable spaces](connected-separable-lots-characterisation.md), $X$ is homeomorphic to $\emptyset$, $\{\ast\}$, $[0, 1]$, $[0, 1)$, or $\mathbb{R}$. Nontriviality rules out $\emptyset$ and $\{\ast\}$, and compactness rules out $[0, 1)$ and $\mathbb{R}$, leaving $X \cong [0, 1]$. $\blacksquare$
