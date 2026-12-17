---
name: Baire Lindelöf subspace of the gated continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedSubspace.Baire
  module: TopologyByExample.Spaces.GatedSubspace
forms:
  subject: the Baire Lindelöf subspace of the gated continuum
---
## Definition

Let $G$ be the [gated continuum](../gated-continuum/index.md), with its monotone continuous surjection $\pi_0 : G \to I^{\mathbb{R}}$ onto the initial cube $I^{\mathbb{R}}$ ($I = [0, 1]$). Define the dense $G_\delta$ subset $B \subseteq I^{\mathbb{R}}$ by
$$B = \bigl\{b \in I^{\mathbb{R}} : b(n) < 1 \text{ for all } n \in \mathbb{N}\bigr\}.$$
The **Baire Lindelöf subspace of the gated continuum** is the preimage
$$X = \pi_0^{-1}(B) \subseteq G$$
with the subspace topology.

## Description

Because $X$ is a dense $G_\delta$ subset of the compact Hausdorff [gated continuum](../gated-continuum/index.md), $X$ is [Baire](baire.md), [Hausdorff](t2.md), [regular](regular.md), [Lindelöf](lindelof.md), [separable](separable.md), [connected](connected.md), [locally connected](locally-connected.md), and [sequentially discrete](sequentially-discrete.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md). It is [not $\sigma$-compact](sigma-compact.md) and [has no countable dispersion set](has-countable-dispersion-set.md).
