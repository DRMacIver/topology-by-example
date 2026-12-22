/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutationLabels
public import TopologyByExample.Theorems.EventualCount
public import TopologyByExample.Theorems.EventualOrder
public import TopologyByExample.Theorems.EventualMotion
public import TopologyByExample.Theorems.EventualLocal

/-!
# Eventually constant permutation labels at the even positions

Common tails make the quotient ultraconnected, so every finite open cover
contains the whole space. The group of countably supported permutations
gives acyclicity and torsion in the fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.EventualPermutationLabels

open CountablePermutations EventualLabels

/-- Sequences with an eventual group label on the even positions and blanks on
the odd positions, modulo simultaneous left multiplication. -/
abbrev Space := EventualLabels.Space G

/-- The preferred sequence has a label at each even index. -/
theorem nonempty : Nonempty Space := ⟨project (first G)⟩

/-- A lift is determined by a sequence of labels and blanks. -/
theorem size : Cardinal.mk Space ≤ Cardinal.continuum :=
  LabelCover.size_of_labels quotient_covering.surjective (v := fun x ↦ x.val.val)
    (fun _ _ h ↦ Subtype.ext (LabelCover.Total.ext h)) CountablePermutations.size

/-- A given lift satisfies at most one single-label test per coordinate. -/
theorem firstCountable : FirstCountableTopology Space := EventualLabels.firstCountable

/-- Normalising a pair of representatives gives a common tail. -/
theorem ultraconnected : UltraconnectedSpace Space := EventualLabels.ultraconnected

/-- Permutations of coordinates and right translations act transitively. -/
theorem homogeneous : HomogeneousSpace Space := EventualLabels.homogeneous

/-- The contraction can hold finitely many prescribed entries fixed. -/
theorem localContractible : LocalHomotopy.LocalContractible Space :=
  EventualLabels.localContractible

/-- The universal cover contracts by switching coordinates. -/
theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover quotient_covering contractible

/-- The group of labels is the fundamental group. -/
theorem fundamentalGroup (x : Space) : Nonempty (G ≃* FundamentalGroup Space x) :=
  LabelCover.group_of_cover quotient_covering contractible x

/-- A transposition provides torsion. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  PermutationLabels.torsion_of_cover quotient_covering contractible

/-- Commuting copies give integral acyclicity. -/
theorem acyclic : AcyclicSpace Space :=
  PermutationLabels.acyclic_of_cover quotient_covering contractible

end TopologyByExample.EventualPermutationLabels
