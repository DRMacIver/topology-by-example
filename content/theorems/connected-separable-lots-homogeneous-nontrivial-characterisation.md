---
name: Nontrivial homogeneous connected separable linearly orderable spaces
kind: characterisation
hypotheses: [connected, separable, linearly-orderable, homogeneous, ~subsingleton]
spaces: [real-line]
status: lean
lean: TopologyByExample.Characterisations.connected_separable_lots_homogeneous_nontrivial
---
## Statement

Every [nontrivial](../properties/subsingleton.md), [homogeneous](../properties/homogeneous.md), [connected](../properties/connected.md), [separable](../properties/separable.md), [linearly orderable](../properties/linearly-orderable.md) space is homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

By the [classification of connected separable linearly orderable spaces](connected-separable-lots-characterisation.md), $X$ is homeomorphic to $\emptyset$, $\{\ast\}$, $[0, 1]$, $[0, 1)$, or $\mathbb{R}$. Nontriviality rules out $\emptyset$ and $\{\ast\}$, and homogeneity rules out $[0, 1]$ and $[0, 1)$ (each has an endpoint whose removal does not disconnect the space, alongside interior points whose removal does). Hence $X \cong \mathbb{R}$. $\blacksquare$
