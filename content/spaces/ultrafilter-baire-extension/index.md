---
name: "Ultrafilter extension by Baire space"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: "inferInstance"
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.UltrafilterBaireExtension.nontrivial
    lean_proof: "TopologyByExample.UltrafilterBaireExtension.nontrivial"
lean:
  type: TopologyByExample.UltrafilterBaireExtension
  module: TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
forms:
  subject: the ultrafilter extension by Baire space
---
## Definition

Let $F$ be a free ultrafilter on $\mathbb{N}$, and let $X = \mathbb{N} \sqcup \mathbb{N}^{\mathbb{N}}$. A subset $U \subseteq X$ is open if and only if $U = \emptyset$, or else $U \cap \mathbb{N} \in F$ and $U \cap \mathbb{N}^{\mathbb{N}}$ is open in the product topology on $\mathbb{N}^{\mathbb{N}}$.

## Description

The space is [T₁](t1.md), [not Hausdorff](t2.md), [locally connected](locally-connected.md), [separable](separable.md) (with $\mathbb{N}$ as a countable dense subset), [biconnected](biconnected.md), and has [no dispersion point](has-dispersion-point.md). Because $\mathbb{N}^{\mathbb{N}}$ is second countable and $\mathbb{N}$ is countable, $X$ is [Lindelöf](lindelof.md). However, $\mathbb{N}^{\mathbb{N}}$ embeds as a closed subspace that is not $\sigma$-compact, so $X$ is [not $\sigma$-compact](sigma-compact.md). Finally, $\mathbb{N}$ is a countable open neighbourhood of $0$ whereas every open neighbourhood of a point in $\mathbb{N}^{\mathbb{N}}$ is uncountable, so $X$ is [not homogeneous](homogeneous.md).
