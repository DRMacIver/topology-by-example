---
name: Connected locally connected Čech-complete spaces are σ-connected
kind: implication
hypotheses: [connected, locally-connected, cech-complete]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.BaireClosedPartitions.cech
---
## Statement

Every [connected](../properties/connected.md),
[locally connected](../properties/locally-connected.md)
[Čech-complete](../properties/cech-complete.md) space is
[σ-connected](../properties/sigma-connected.md).

## Proof

Write $X$ as a $G_\delta$ subset of a Hausdorff compactification $K$.
For a closed subspace $F$ of $X$, let $C$ be its closure in $K$.
Then $F=C\cap X$ is a dense $G_\delta$ subset of the compact Hausdorff
space $C$, so $F$ is Čech complete.

Thus every closed subspace is
[strongly Choquet](cech-complete-implies-strongly-choquet.md) and hence
[Baire](strongly-choquet-implies-baire.md).
Apply the [closed partition criterion](baire-closed-subspaces-locally-connected-closed-partitions.md)
to $X$. $\blacksquare$
