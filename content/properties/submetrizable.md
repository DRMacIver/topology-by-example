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

A submetrizable space has a coarser [metrizable](../theorems/metrizable-implies-submetrizable.md) topology. It keeps the consequences of metrizability that pass to finer topologies: it is [functionally Hausdorff](../theorems/submetrizable-implies-functionally-hausdorff.md) and has a [$G_\delta$-diagonal](../theorems/submetrizable-implies-gdelta-diagonal.md). The [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) and the [Niemytzki plane](../spaces/niemytzki-plane/index.md) are submetrizable but not metrizable. For [countably compact](../theorems/submetrizable-countably-compact-implies-metrizable.md) spaces submetrizability is equivalent to metrizability.
