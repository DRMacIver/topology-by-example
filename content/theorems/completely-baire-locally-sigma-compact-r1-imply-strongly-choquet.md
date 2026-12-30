---
name: 'Completely Baire locally σ-compact R₁ spaces are strongly Choquet'
kind: implication
hypotheses: [completely-baire, locally-sigma-compact, r1]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.BranchHedgehog.Choquet.of_r1
---
## Statement

Every [completely Baire](../properties/completely-baire.md)
[locally σ-compact](../properties/locally-sigma-compact.md)
[R₁](../properties/r1.md) space is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

In an R₁ space the closure of a compact set $K$ is compact.
Indeed, a point distinguishable from every point of $K$ can
be separated from each of them by disjoint open sets. Finitely
many of the open sets on the $K$ side cover $K$, so the point
is outside its closure. Thus every point in the closure is
indistinguishable from some point of $K$. An open cover of
the closure has a finite subfamily covering $K$ and that same
subfamily covers the closure.

Each point has a neighbourhood covered by countably many
compact sets. Replace these sets by their closures. They
are compact R₁ subspaces, hence
[strongly Choquet](weakly-locally-compact-r1-implies-strongly-choquet.md).
The [local closed cover theorem](completely-baire-local-closed-covers-choquet.md)
gives the result. $\blacksquare$
