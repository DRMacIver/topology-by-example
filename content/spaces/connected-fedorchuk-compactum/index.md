---
name: Connected Fedorchuk compactum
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
  type: TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman) and Chapter 19
  - source: encyclopedia-general-topology
    locator: p. 166
forms:
  subject: the connected Fedorchuk compactum
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Construct a transfinite inverse system of compact connected subspaces $X_\alpha \subseteq [0, 1]^\alpha$ ($\alpha < \omega_1$) in which each successor stage splits a scheduled point $p_\alpha \in X_\alpha$ into a connected unit-interval fibre $[0, 1]$ via a continuous piecewise-linear annulus map of the stage pseudometric, guided by a $\diamondsuit$-sequence so that every diamond-guessed countable set accumulating at $p_\alpha$ has closure containing the entire fibre $\{p_\alpha\} \times [0, 1]$. The **connected Fedorchuk compactum** is the inverse limit $X = X_{\omega_1}$.

## Description

The connected Fedorchuk compactum is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [completely normal](../../properties/completely-normal.md), [hereditarily separable](../../properties/hereditarily-separable.md), [countably tight](../../properties/countable-tightness.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet it has cardinality $2^{\mathfrak{c}}$ (failing [cardinality at most continuum](../../properties/cardinality-at-most-c.md)), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and contains no copy of $\beta\mathbb{N}$ (a connected Efimov space under $\diamondsuit$).
