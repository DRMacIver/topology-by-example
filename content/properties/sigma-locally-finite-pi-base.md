---
name: 'Has a σ-locally finite $\pi$-base'
role: main
counted: false
lean: (TopologyByExample.SigmaLocallyFinitePiBase X)
lean_invariant: TopologyByExample.SigmaLocallyFinitePiBase.invariant
forms:
  noun: 'σ-locally finite $\pi$-base'
  predicate: 'has a σ-locally finite $\pi$-base'
  negation: 'has no σ-locally finite $\pi$-base'
  plural: 'have a σ-locally finite $\pi$-base'
  plural_negation: 'have no σ-locally finite $\pi$-base'
---
## Definition

A space $X$ has a **σ-locally finite $\pi$-base** if it has a family
$\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n$ of nonempty open sets
such that every nonempty open subset of $X$ contains a member of
$\mathcal B$, and each $\mathcal B_n$ is locally finite. The latter
means that every point has a neighbourhood meeting only finitely many
members of $\mathcal B_n$.

## Motivation

Each [countable $\pi$-base](../theorems/countable-pi-weight-implies-sigma-locally-finite-pi-base.md)
has this form, as does every
[σ-locally finite base](../theorems/sigma-locally-finite-base-implies-sigma-locally-finite-pi-base.md)
after discarding the empty set. In a
[weakly Lindelöf space](../theorems/weakly-lindelof-sigma-locally-finite-pi-base-imply-countable-pi-weight.md)
local finiteness forces each family $\mathcal B_n$ to be countable.
The same decomposition permits a choice of points from the members
of each family that relates the
[Volterra and Baire properties](../theorems/volterra-sigma-locally-finite-pi-base-gdelta-points-imply-baire.md).
A [first countable space with dense isolated points](../spaces/all-sequence-tips/index.md)
can fail to have a σ-locally finite $\pi$-base.
