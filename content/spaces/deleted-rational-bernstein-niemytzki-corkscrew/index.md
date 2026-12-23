---
name: Deleted rational Bernstein–Niemytzki corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.deletedRatNiemytzkiCorkscrew_not_completelyRegular)"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.OpenProblemFrontierSpaces.deletedRatNiemytzkiCorkscrew_not_completelyRegular)"}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: the deleted rational Bernstein–Niemytzki corkscrew
---
## Definition

Take integer-indexed copies of the rational subspace of the Niemytzki plane (the real axis together with all upper half-plane points having rational coordinates), glue consecutive levels alternately along a Bernstein set $B \subseteq \mathbb{R}$ and its complement $\mathbb{R} \setminus B$, adjoin two ideal ends, and delete the lower ideal end.

## Description

This space is regular, Hausdorff, separable, and first countable, yet it is not completely regular because every continuous real-valued function takes the same value at both ends of the undeleted corkscrew.
