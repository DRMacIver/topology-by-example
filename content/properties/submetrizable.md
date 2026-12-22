---
name: Submetrizable
aliases: [has a metrizable compression]
role: secondary
cross_ids:
  pi-base: P000112
lean: TopologyByExample.SubmetrizableSpace X
lean_invariant: TopologyByExample.Homeomorph.submetrizableSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class (a metrizable topology coarser than the
    space's own; in the order on topologies used formally a coarser topology is larger), so the
    two agree by unfolding.
  lean: [TopologyByExample.submetrizableSpace_iff]
forms:
  adjective: submetrizable
  predicate: is submetrizable
  negation: is not submetrizable
  plural: are submetrizable
  plural_negation: are not submetrizable
---
## Definition

A space $X$ is **submetrizable** if there is a metrizable topology on the set $X$ that is
coarser than the topology of $X$: every set open in the metrizable topology is open in $X$.

Equivalently, there is a continuous injective map $f$ from $X$ to a metrizable space $M$.
Given such a topology, the identity map from $X$ to the set $X$ with the coarser metrizable
topology is one. Given such a map, the sets $f^{-1}(U)$, $U$ open in $M$, form a topology on $X$
coarser than that of $X$, since $f$ is continuous; with it $f$ is a homeomorphism onto its image,
because $f$ is injective, and a subspace of a metrizable space is metrizable.

## Motivation

Submetrizability captures spaces that are not necessarily [metrizable](metrizable.md) themselves, yet still admit enough continuous real-valued functions to separate points via a coarser metric topology. Every submetrizable space is [Hausdorff](t2.md) and has a $G_\delta$-diagonal, since the diagonal is closed and $G_\delta$ in the coarser metrizable topology. Many familiar non-metrizable spaces, such as the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md), are submetrizable because their topology refines the Euclidean topology.
