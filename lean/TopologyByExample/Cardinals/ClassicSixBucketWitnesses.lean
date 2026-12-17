/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.GchConsistency

/-!
# Bucket B and Bucket D witnesses for the Classic Six classification

Extracted from `ClassicSixWitnesses` so that ZFC, CH, GCH, and conditional witness evaluators
do not depend transitively on the `GchConsistency` / `BucketDGCH` forcing chain.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model), and
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal

namespace TopologyByExample.Cardinals

/-! ### Part 1B: Bucket B (Higher Souslin Trees) and Bucket D (First-Countable `ℵ₁`-cc `ℵ₂`) -/

/-- The strictly increasing aleph chain `n ↦ ℵ_n`. -/
private noncomputable def alephNatChain (n : Nat) : Cardinal.{0} := Cardinal.aleph.{0} n

private theorem alephNatChain_strictMono : StrictMono alephNatChain := by
  intro a b hab
  exact Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast hab)

private theorem denseRank8_of_alephNat_vec {X : Type} [TopologicalSpace X]
    (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1)
    {v : Fin 6 → Nat}
    (hv : classicSixVec X = fun i ↦ alephNatChain (v i)) :
    denseRank8 (classicEightVec X) =
      denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5] := by
  have h8 : classicEightVec X =
      fun i ↦ alephNatChain ((![0, 1, v 0, v 1, v 2, v 3, v 4, v 5] : Fin 8 → Nat) i) := by
    ext i; fin_cases i
    · exact Cardinal.aleph_zero.symm
    · exact hCH.trans (by simp [alephNatChain])
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [h8, denseRank8_comp_strictMono alephNatChain_strictMono]


/-- Kernel-checked summary of `bucketBRanksLit` and `bucketDRanksLit`: exact counts (`4` and `2`),
strictly sorted keys, GCH-core membership, and mutual disjointness from all `286` earlier GCH
witnesses. -/
theorem bucketsBD_ranks_summary :
    bucketBRanksLit.length = 4 ∧
    bucketDRanksLit.length = 2 ∧
    isStrictlySorted (bucketBRanksLit.map Rank8.key) = true ∧
    isStrictlySorted (bucketDRanksLit.map Rank8.key) = true ∧
    (bucketBRanksLit.all fun r ↦
      !chExtraRanks.contains r && !gchExtraRanksLit.contains r &&
      !bucketDRanksLit.contains r && r.isGchRule) = true ∧
    (bucketDRanksLit.all fun r ↦
      !chExtraRanks.contains r && !gchExtraRanksLit.contains r && r.isGchRule) = true ∧
    (zfcWitnessRanks.all fun r ↦
      !bucketBRanksLit.contains r && !bucketDRanksLit.contains r) = true := by
  decide +kernel

/-- Every one of the `4` Bucket B profiles is realised by an explicit infinite Hausdorff space
under `GCH ∧ ExistsHigherSouslinTrees123`. -/
theorem bucketBRanks_realised (hGCH : GCH.{0}) (hT : ExistsHigherSouslinTrees123)
    {r : Rank8} (hr : r ∈ bucketBRanksLit) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1 := ch_of_gch hGCH
  obtain ⟨⟨T₁⟩, ⟨T₂⟩, ⟨T₃⟩⟩ := hT
  simp only [bucketBRanksLit, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl
  · have : Infinite (HigherSuslinContinuum T₁) :=
      HigherSuslinContinuum.infinite_of_aleph0_le T₁ (Cardinal.aleph0_le_aleph 1)
    refine ⟨HigherSuslinPinned T₁, inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (HigherSuslinPinned T₁) =
        fun i ↦ alephNatChain (![1, 2, 2, 0, 1, 2] i) := by
      rw [classicSixVec_bucketB_122012 hGCH T₁]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide
  · have : Infinite (HigherSuslinContinuum T₂) :=
      HigherSuslinContinuum.infinite_of_aleph0_le T₂ (Cardinal.aleph0_le_aleph 2)
    refine ⟨HigherSuslinPinned T₂, inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (HigherSuslinPinned T₂) =
        fun i ↦ alephNatChain (![2, 3, 3, 0, 2, 3] i) := by
      rw [classicSixVec_bucketB_233023 hGCH T₂]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide
  · have : Infinite (HigherSuslinContinuum T₂) :=
      HigherSuslinContinuum.infinite_of_aleph0_le T₂ (Cardinal.aleph0_le_aleph 2)
    refine ⟨HigherSuslinPinned T₂ ⊕ NiemytzkiSub 𝔠 le_rfl,
      inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (HigherSuslinPinned T₂ ⊕ NiemytzkiSub 𝔠 le_rfl) =
        fun i ↦ alephNatChain (![2, 3, 3, 1, 2, 3] i) := by
      rw [classicSixVec_bucketB_233123 hGCH T₂]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide
  · have : Infinite (HigherSuslinContinuum T₃) :=
      HigherSuslinContinuum.infinite_of_aleph0_le T₃ (Cardinal.aleph0_le_aleph 3)
    refine ⟨HigherSuslinPinned T₃ ⊕ DiscreteCard (Cardinal.aleph.{0} 2),
      inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (HigherSuslinPinned T₃ ⊕ DiscreteCard (Cardinal.aleph.{0} 2)) =
        fun i ↦ alephNatChain (![3, 4, 4, 2, 3, 4] i) := by
      rw [classicSixVec_bucketB_344234 hGCH T₃]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide

/-- Every one of the `2` Bucket D profiles is realised by an explicit infinite Hausdorff space
under `CH ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness`. -/
theorem bucketDRanks_realised (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1)
    (hD1 : ExistsBucketD1Witness) (hD2 : ExistsBucketD2Witness)
    {r : Rank8} (hr : r ∈ bucketDRanksLit) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨W₁⟩ := hD1
  obtain ⟨W₂⟩ := hD2
  simp only [bucketDRanksLit, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl
  · refine ⟨BucketD1Space W₁, inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (BucketD1Space W₁) = fun i ↦ alephNatChain (![1, 2, 2, 1, 0, 2] i) := by
      rw [classicSixVec_bucketD1 hCH W₁]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide
  · refine ⟨BucketD2Space W₂, inferInstance, inferInstance, inferInstance, ?_⟩
    have hv : classicSixVec (BucketD2Space W₂) = fun i ↦ alephNatChain (![1, 2, 2, 2, 0, 2] i) := by
      rw [classicSixVec_bucketD2 hCH W₂]
      ext i; fin_cases i <;> simp [alephNatChain]
    rw [denseRank8_of_alephNat_vec hCH hv]; decide

/-- Helper: the `286` base GCH witness profiles are duplicate-free and realised under `GCH`. -/
private theorem gchBaseRanks_nodup_and_realised (hGCH : GCH.{0}) :
    let ranks : List Rank8 := (zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit
    ranks.length = 286 ∧ ranks.Nodup ∧
      ∀ r ∈ ranks, ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
        denseRank8 (classicEightVec X) = r := by
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1 := ch_of_gch hGCH
  have hnodup_ch : chExtraRanks.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key chExtraRanks chExtraRanks_disjoint_zfc.2.2
  have hnodup_gch : gchExtraRanksLit.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key gchExtraRanksLit gchExtraRanks_summary.2.1
  have hdisj1 : ∀ a ∈ zfcWitnessRanks, ∀ b ∈ chExtraRanks, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    have h := List.all_eq_true.mp chExtraRanks_disjoint_zfc.1 a ha
    simp only [Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not] at h
    exact h hb
  have hnodup12 : (zfcWitnessRanks ++ chExtraRanks).Nodup :=
    List.nodup_append.mpr ⟨zfcWitnessRanks_nodup, hnodup_ch, hdisj1⟩
  have hdisj2 : ∀ a ∈ zfcWitnessRanks ++ chExtraRanks, ∀ b ∈ gchExtraRanksLit, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    rcases List.mem_append.mp ha with hz | hc
    · have h := List.all_eq_true.mp gchExtraRanks_summary.2.2.2 a hz
      simp only [Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not] at h
      exact h hb
    · have h := List.all_eq_true.mp gchExtraRanks_summary.2.2.1 a hb
      simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
        decide_eq_false_iff_not] at h
      exact h.1 hc
  refine ⟨?_, List.nodup_append.mpr ⟨hnodup12, hnodup_gch, hdisj2⟩, fun r hr ↦ ?_⟩
  · rw [List.length_append, List.length_append, zfcWitnessRanks_length, gchExtraRanks_summary.1]
    rfl
  · rcases List.mem_append.mp hr with h12 | hg
    · rcases List.mem_append.mp h12 with hz | hc
      · exact zfcWitnessRanks_realised hz
      · exact chExtraRanks_realised hCH hc
    · exact gchExtraRanks_realised hGCH (gchExtraRanks_eq_lit.symm ▸ hg)

/-- **Bucket B GCH cardinality lower bound**: under `GCH ∧ ExistsHigherSouslinTrees123` (certified
consistent with ZFC by `gchAndHigherSouslinTrees123ConsistentWithZFC`), at least `290` distinct
Classic Six profiles (`95.4%` of the `304`-element GCH core) are realised. -/
theorem realisedRows_ncard_ge_of_gch_higherSouslin (hGCH : GCH.{0})
    (hT : ExistsHigherSouslinTrees123) : 290 ≤ realisedRows.ncard := by
  obtain ⟨hlen0, hnodup0, hreal0⟩ := gchBaseRanks_nodup_and_realised hGCH
  have hnodupB : bucketBRanksLit.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key bucketBRanksLit bucketsBD_ranks_summary.2.2.1
  have hdisjB : ∀ a ∈ (zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit,
      ∀ b ∈ bucketBRanksLit, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    rcases List.mem_append.mp ha with h12 | hg
    · rcases List.mem_append.mp h12 with hz | hc
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.2 a hz
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.1 hb
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.1 a hb
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.1.1.1 hc
    · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.1 a hb
      simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
        decide_eq_false_iff_not] at h
      exact h.1.1.2 hg
  let ranks := ((zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit) ++ bucketBRanksLit
  have hnodup : ranks.Nodup := List.nodup_append.mpr ⟨hnodup0, hnodupB, hdisjB⟩
  have hlen : ranks.length = 290 := by
    rw [List.length_append, hlen0, bucketsBD_ranks_summary.1]
  rw [← hlen]
  refine length_le_realisedRows_ncard ranks hnodup fun r hr ↦ ?_
  rcases List.mem_append.mp hr with h0 | hB
  · exact hreal0 r h0
  · exact bucketBRanks_realised hGCH hT hB

/-- **Bucket D GCH cardinality lower bound**: under
`GCH ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness` (certified consistent with ZFC by
`gchAndBucketDWitnessesConsistentWithZFC`), at least `288` distinct Classic Six profiles (`94.7%`
of the `304`-element GCH core) are realised. -/
theorem realisedRows_ncard_ge_of_gch_bucketD (hGCH : GCH.{0})
    (hD1 : ExistsBucketD1Witness) (hD2 : ExistsBucketD2Witness) : 288 ≤ realisedRows.ncard := by
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1 := ch_of_gch hGCH
  obtain ⟨hlen0, hnodup0, hreal0⟩ := gchBaseRanks_nodup_and_realised hGCH
  have hnodupD : bucketDRanksLit.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key bucketDRanksLit bucketsBD_ranks_summary.2.2.2.1
  have hdisjD : ∀ a ∈ (zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit,
      ∀ b ∈ bucketDRanksLit, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    rcases List.mem_append.mp ha with h12 | hg
    · rcases List.mem_append.mp h12 with hz | hc
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.2 a hz
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.2 hb
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.1 a hb
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.1.1 hc
    · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.1 a hb
      simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
        decide_eq_false_iff_not] at h
      exact h.1.2 hg
  let ranks := ((zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit) ++ bucketDRanksLit
  have hnodup : ranks.Nodup := List.nodup_append.mpr ⟨hnodup0, hnodupD, hdisjD⟩
  have hlen : ranks.length = 288 := by
    rw [List.length_append, hlen0, bucketsBD_ranks_summary.2.1]
  rw [← hlen]
  refine length_le_realisedRows_ncard ranks hnodup fun r hr ↦ ?_
  rcases List.mem_append.mp hr with h0 | hD
  · exact hreal0 r h0
  · exact bucketDRanks_realised hCH hD1 hD2 hD

/-- **Combined Buckets B + D GCH cardinality lower bound**: under `GCH` together with
`ExistsHigherSouslinTrees123`, `ExistsBucketD1Witness`, and `ExistsBucketD2Witness`, at least
`292` distinct Classic Six profiles (`96.1%` of the `304`-element GCH core) are realised, leaving
`12` GCH-core frontier profiles (Buckets A and C). -/
theorem realisedRows_ncard_ge_of_gch_bucketsBD (hGCH : GCH.{0})
    (hT : ExistsHigherSouslinTrees123)
    (hD1 : ExistsBucketD1Witness) (hD2 : ExistsBucketD2Witness) : 292 ≤ realisedRows.ncard := by
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph.{0} 1 := ch_of_gch hGCH
  obtain ⟨hlen0, hnodup0, hreal0⟩ := gchBaseRanks_nodup_and_realised hGCH
  have hnodupB : bucketBRanksLit.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key bucketBRanksLit bucketsBD_ranks_summary.2.2.1
  have hnodupD : bucketDRanksLit.Nodup :=
    nodup_of_isStrictlySorted_map Rank8.key bucketDRanksLit bucketsBD_ranks_summary.2.2.2.1
  have hdisjBD : ∀ a ∈ bucketBRanksLit, ∀ b ∈ bucketDRanksLit, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.1 a ha
    simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
      decide_eq_false_iff_not] at h
    exact h.1.2 hb
  have hnodupBD : (bucketBRanksLit ++ bucketDRanksLit).Nodup :=
    List.nodup_append.mpr ⟨hnodupB, hnodupD, hdisjBD⟩
  have hdisj0 : ∀ a ∈ (zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit,
      ∀ b ∈ bucketBRanksLit ++ bucketDRanksLit, a ≠ b := by
    intro a ha b hb hEq; subst hEq
    rcases List.mem_append.mp hb with hB | hD
    · rcases List.mem_append.mp ha with h12 | hg
      · rcases List.mem_append.mp h12 with hz | hc
        · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.2 a hz
          simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
            decide_eq_false_iff_not] at h
          exact h.1 hB
        · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.1 a hB
          simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
            decide_eq_false_iff_not] at h
          exact h.1.1.1 hc
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.1 a hB
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.1.1.2 hg
    · rcases List.mem_append.mp ha with h12 | hg
      · rcases List.mem_append.mp h12 with hz | hc
        · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.2 a hz
          simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
            decide_eq_false_iff_not] at h
          exact h.2 hD
        · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.1 a hD
          simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
            decide_eq_false_iff_not] at h
          exact h.1.1 hc
      · have h := List.all_eq_true.mp bucketsBD_ranks_summary.2.2.2.2.2.1 a hD
        simp only [Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
          decide_eq_false_iff_not] at h
        exact h.1.2 hg
  let ranks :=
    ((zfcWitnessRanks ++ chExtraRanks) ++ gchExtraRanksLit) ++ (bucketBRanksLit ++ bucketDRanksLit)
  have hnodup : ranks.Nodup := List.nodup_append.mpr ⟨hnodup0, hnodupBD, hdisj0⟩
  have hlen : ranks.length = 292 := by
    rw [List.length_append, hlen0, List.length_append,
      bucketsBD_ranks_summary.1, bucketsBD_ranks_summary.2.1]
  rw [← hlen]
  refine length_le_realisedRows_ncard ranks hnodup fun r hr ↦ ?_
  rcases List.mem_append.mp hr with h0 | hBD
  · exact hreal0 r h0
  · rcases List.mem_append.mp hBD with hB | hD
    · exact bucketBRanks_realised hGCH hT hB
    · exact bucketDRanks_realised hCH hD1 hD2 hD


/-! ### Axiom checks -/

assert_standard_axioms realisedRows_ncard_ge_of_gch_higherSouslin
assert_standard_axioms realisedRows_ncard_ge_of_gch_bucketD
assert_standard_axioms realisedRows_ncard_ge_of_gch_bucketsBD

end TopologyByExample.Cardinals
