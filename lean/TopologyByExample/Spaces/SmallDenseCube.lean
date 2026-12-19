/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchCore
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A small dense subspace of a large Cantor cube

Density preserves the cellularity of the cube and the character of each
point that remains in the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal
open scoped Cardinal

namespace TopologyByExample.SmallDenseCube

open Cardinals

/-- A dense subset of the Cantor cube on the power set of the reals. -/
abbrev Space := ↥(cantorTwoPowDenseSet 𝔠)

instance : Infinite Space := by
  have : Infinite (CantorCube (2 ^ 𝔠)) :=
    CantorCube.infinite (aleph0_le_continuum.trans (cantor _).le)
  exact (cantorTwoPowDenseSet_dense 𝔠).infinite.to_subtype

/-- The chosen dense set has cardinality at most the continuum. -/
theorem small : #Space ≤ 𝔠 :=
  cantorTwoPowDenseSet_mk_le aleph0_le_continuum

/-- The countable chain condition passes from the cube to the dense set. -/
theorem ccc : ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  apply cellularity_eq_aleph0_iff.mp
  exact (cellularity_dense_subtype (cantorTwoPowDenseSet_dense 𝔠)).trans
    (CantorCube.cellularity_eq _)

/-- Every neighbourhood base in the subspace has to control all the coordinates. -/
theorem localCharacter_eq (x : Space) : localCharacter Space x = 2 ^ 𝔠 := by
  rw [localCharacter_dense_subtype (cantorTwoPowDenseSet_dense 𝔠) x,
    CantorCube.localCharacter_eq (aleph0_le_continuum.trans (cantor _).le)]

/-- No basis has size at most the continuum. -/
theorem large : ¬ WeightAtMostContinuum Space := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty Space)
  have hw : weight Space ≤ 𝔠 := (weight_le_iff aleph0_le_continuum).mpr h.out
  exact (cantor 𝔠).not_ge ((localCharacter_eq x).ge.trans
    ((localCharacter_le_character x).trans ((character_le_weight _).trans hw)))

end TopologyByExample.SmallDenseCube
