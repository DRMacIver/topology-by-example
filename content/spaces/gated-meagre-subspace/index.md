---
name: Meagre Lindelöf subspace of the gated continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedSubspace.Meagre
  module: TopologyByExample.Spaces.GatedSubspace
forms:
  subject: the meagre Lindelöf subspace of the gated continuum
---
## Definition

Let $G$ be the [gated continuum](../gated-continuum/index.md), with its monotone continuous surjection $\pi_0 : G \to I^{\mathbb{R}}$ onto the initial cube $I^{\mathbb{R}}$ ($I = [0, 1]$). Define the subset $M \subseteq I^{\mathbb{R}}$ by
$$M = \bigl\{b \in I^{\mathbb{R}} : b(n) < 1 \text{ for all } n \in \mathbb{N}, \text{ and } b(0) \in \mathbb{Q} \text{ or } b(1) \in \mathbb{Q}\bigr\}.$$
The **meagre Lindelöf subspace of the gated continuum** is the preimage
$$X = \pi_0^{-1}(M) \subseteq G$$
with the subspace topology.

## Description

Because $\pi_0$ is a monotone continuous surjection from a compact Hausdorff space and every successor stage preserves local connectedness of preimages, $X$ is [Hausdorff](t2.md), [regular](regular.md), [Lindelöf](lindelof.md), [separable](separable.md), [connected](connected.md), and [locally connected](locally-connected.md). As a subspace of the gated continuum containing an infinite closed slice, it is [sequentially discrete](sequentially-discrete.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md). It is [not $\sigma$-compact](sigma-compact.md), [not of second category](second-category.md), and [has no countable dispersion set](has-countable-dispersion-set.md).
