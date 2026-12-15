/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCubeRank
public import TopologyByExample.Cardinals.BranchCubeDensity
public import TopologyByExample.Cardinals.BranchCubeLindelof

/-!
# A ccc Lindelöf space with density the continuum and character above its cardinality

The labels control density, the branches supply a large discrete subspace,
and the independent-tail construction raises the character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.BranchCube

/-- At every infinite density κ one can have cardinality strictly larger than κ
and character strictly larger still, while preserving ccc and Lindelöfness. -/
theorem exists_vec {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, κ, 2 ^ ((2 : Cardinal.{0}) ^ height κ), ℵ₀,
        2 ^ ((2 : Cardinal.{0}) ^ height κ), 2 ^ height κ] := by
  let I := (height κ).ord.ToType
  have hI : #I = height κ := by rw [mk_toType, card_ord]
  have : NoMaxOrder I := Cardinal.noMaxOrder (aleph0_le_height hκ)
  have : Infinite I := aleph0_le_mk_iff.mp (hI.symm ▸ aleph0_le_height hκ)
  have hk : ℵ₀ ≤ #κ.out := by rwa [mk_out]
  have hi : #I ≤ #κ.out := by rw [hI, mk_out]; exact height_le κ
  have hbig : #κ.out < 2 ^ #I := by rw [mk_out, hI]; exact lt_power_height κ
  let w := discreteWitness κ.out I hk hi hbig
  have hL : lindelofDegree (carrier κ.out I) = ℵ₀ :=
    lindelofDegree_eq_aleph0_iff.mpr (isLindelof_iff_lindelofSpace.mp (lindelof κ.out I))
  refine ⟨IndepTailApex (carrier κ.out I) w, inferInstance, inferInstance, inferInstance, ?_⟩
  rw [classicSixVec_indepTailApex, cellularity_eq, density_eq κ.out I hk hi (mk_node_le hκ),
    hL, card_eq κ.out I hk hi hbig, mk_out, hI]

/-- The rank of the branch construction at density continuum. -/
def apexRank : Rank8 := ⟨0, 1, 0, 1, 3, 0, 3, 2⟩

/-- The branch construction is outside the previous finite-sum list. -/
theorem apexRank_not_mem : apexRank ∉ zfcWitnessRanks := by
  decide +kernel

/-- An unconditional witness of the rank previously called Bucket C. -/
theorem apexRank_realised :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = apexRank := by
  obtain ⟨X, t, h, h₂, hv⟩ := exists_vec aleph0_le_continuum
  exact ⟨X, t, h, h₂, rank_of_vec (lt_power_height 𝔠) hv⟩

/-- All unconditional ranks from the original lists and the branch construction. -/
def unconditionalRanks : List Rank8 := apexRank :: zfcWitnessRanks

theorem unconditionalRanks_nodup : unconditionalRanks.Nodup :=
  List.nodup_cons.mpr ⟨apexRank_not_mem, zfcWitnessRanks_nodup⟩

theorem unconditionalRanks_length : unconditionalRanks.length = 278 := by
  rw [unconditionalRanks, List.length_cons, zfcWitnessRanks_length]

theorem unconditionalRanks_realised {r : Rank8} (hr : r ∈ unconditionalRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_cons.mp hr with rfl | h
  · exact apexRank_realised
  · exact zfcWitnessRanks_realised h

/-- At least 278 distinct profiles occur in ZFC. -/
theorem realisedRows_ncard_ge : 278 ≤ realisedRows.ncard := by
  rw [← unconditionalRanks_length]
  exact length_le_realisedRows_ncard unconditionalRanks unconditionalRanks_nodup
    (fun _ hr ↦ unconditionalRanks_realised hr)

assert_standard_axioms exists_vec
assert_standard_axioms apexRank_realised
assert_standard_axioms realisedRows_ncard_ge

end TopologyByExample.Cardinals.BranchCube
