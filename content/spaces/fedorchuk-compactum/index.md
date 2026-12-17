---
name: Fedorchuk’s compactum
aliases: [Fedorchuk’s 1975 space]
construction: base
requires: [diamond]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.Fedorchuk.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffFedorchuk
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman) and Chapter 19
  - source: encyclopedia-general-topology
    locator: p. 166
forms:
  subject: Fedorchuk’s compactum
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Construct a transfinite inverse system of closed subspaces $X_\alpha \subseteq \{0, 1\}^{\mathbb{N} \times \alpha}$ ($\alpha < \omega_1$) in which each successor stage splits a scheduled point of $X_\alpha$ into a copy of the Cantor set $\{0, 1\}^{\mathbb{N}}$ via a locally constant map defined on a locally finite family of clopen shells converging to that point, guided by a $\diamondsuit$-sequence guessing countable subsets of earlier projections so that every earlier diamond-guessed countable set accumulating at the split point accumulates at every point of the new Cantor fibre. **Fedorchuk’s compactum** is the inverse limit $X = X_{\omega_1}$.

## Description

Fedorchuk’s compactum $X$ is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [completely normal](../../properties/completely-normal.md), [hereditarily separable](../../properties/hereditarily-separable.md), [countably tight](../../properties/countable-tightness.md), and of [weight at most continuum](../../properties/weight-at-most-c.md). Yet every infinite closed subset of $X$ contains an entire fibre of cardinality $2^{\aleph_1} = 2^{\mathfrak{c}}$, so $X$ has cardinality $2^{\mathfrak{c}}$ (failing [cardinality at most continuum](../../properties/cardinality-at-most-c.md)), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), is [not sequentially compact](../../properties/sequentially-compact.md), and contains no copy of $\beta\mathbb{N}$ (an Efimov space under $\diamondsuit$).
