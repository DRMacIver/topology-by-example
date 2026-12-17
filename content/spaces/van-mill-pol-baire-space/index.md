---
name: van Mill–Pol Baire space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by have h : Nontrivial TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace := by { by_contra! h; exact TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_countablePower_not_baire inferInstance }; exact h.to_nonempty"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by by_contra! h; exact TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_countablePower_not_baire inferInstance"}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: the van Mill–Pol Baire space
---
## Definition

Fix a stationary co-stationary subset $B$ of $\omega_1$ from an Ulam partition.
Give $\omega_1$ the discrete topology. For $S\subseteq\omega_1$ let
$$
X(S)=\{x\in\omega_1^{\mathbb N}:\sup_n x_n\in S\}
$$
with the subspace topology from the product. The **van Mill–Pol Baire space**
is the disjoint sum $X(B)\sqcup X(\omega_1\setminus B)$.

## Description

Both summands are Baire, so the [sum is Baire](baire.md), yet its
[countable power fails to be Baire](../countable-power-van-mill-pol-baire-space/baire.md).
