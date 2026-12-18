---
name: Locally connected homogeneous Polish spaces with a cut point
kind: characterisation
hypotheses: [locally-connected, homogeneous, polish, has-cut-point]
spaces: [real-line]
status: lean
lean: TopologyByExample.Characterisations.connected_lc_homogeneous_polish_cutPoint
---
## Statement

Every [locally connected](../properties/locally-connected.md), [homogeneous](../properties/homogeneous.md), [Polish](../properties/polish.md) space [with a cut point](../properties/has-cut-point.md) is homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

By homogeneity, every point of $X$ is a cut point. A connected locally connected Hausdorff space in which every point is a cut point has a canonical separation order (choosing one of the two complementary open sides at each point consistently via nesting), and local connectedness ensures the open rays coincide with the original topology, so $X$ is linearly orderable. Because $X$ is Polish it is separable, and having a cut point makes it nontrivial; hence $X \cong \mathbb{R}$ by the [characterisation of nontrivial homogeneous connected separable linearly orderable spaces](connected-separable-lots-homogeneous-nontrivial-characterisation.md). $\blacksquare$
