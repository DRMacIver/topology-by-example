---
name: Connected locally injectively path connected P-spaces are injectively path connected
kind: implication
hypotheses: [p-space, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_of_pSpace_preconnected_locally
---
## Statement

Every [connected](../properties/connected.md), [locally injectively path connected](../properties/locally-injectively-path-connected.md)
[P-space](../properties/p-space.md) is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Write $x\sim y$ if $x=y$ or there is an injective path from $x$ to $y$. This
relation is reflexive by definition and symmetric by reversal of paths.
[Joining injective paths in P-spaces](joining-injective-paths-in-p-spaces.md)
gives transitivity.

Each point has an open injectively path connected neighbourhood contained in
its equivalence class. Hence every class is open, and its complement is open
as a union of other classes. By connectedness any two points therefore lie
in the same class. $\blacksquare$
