/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.IndependentSums
public import TopologyByExample.Cardinals.RankedCubeWitness
public import TopologyByExample.Cardinals.BranchSums
public import TopologyByExample.Cardinals.LargeContinuumBernstein

/-!
# Accounting for all Classic Six profiles allowed by GCH

The partition is a finite theorem in ZFC. Realising a part may require
extra hypotheses. In particular, the last two parts admit separate
consistency proofs. The theorem realising every part simultaneously takes
both hypotheses explicitly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

/-- The existence question for one profile of an infinite Hausdorff space. -/
def Realised (r : Rank8) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
    denseRank8 (classicEightVec X) = r

/-- The profile with countable cellularity, Lindelöf degree and character,
and with density, weight and size equal to the continuum. -/
def firstCountable : Rank8 := ⟨0, 1, 0, 1, 1, 0, 0, 1⟩

/-- The finite-label refinement of the reals has this profile in ZFC. -/
theorem firstCountable_realised : Realised firstCountable := by
  obtain ⟨X, t, hi, ht, hv⟩ := BernsteinLabels.exists_vec
  refine ⟨X, t, hi, ht, ?_⟩
  have he : classicEightVec X = fun i ↦
      bethChain ((![0, 1, 0, 1, 1, 0, 0, 1] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · rfl
    · exact bethChain_one.symm
    · exact congrFun hv 0
    · exact (congrFun hv 1).trans bethChain_one.symm
    · exact (congrFun hv 2).trans bethChain_one.symm
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact (congrFun hv 5).trans bethChain_one.symm
  rw [he, denseRank8_comp_strictMono bethChain_strictMono]
  decide

/-- Witnesses beyond the original 277 unconditional sums. -/
def newRanks := BranchCube.apexRank :: branchFortRank :: firstCountable ::
  (RankedCube.ranks ++ IndependentCube.ranks)

/-- Profiles with unconditional witnesses. -/
def zfc : List Rank8 := zfcWitnessRanks ++ newRanks

/-- The one remaining first-countable witness from the original seven recipes. -/
def high : Rank8 := ⟨0, 1, 2, 2, 2, 1, 0, 2⟩

/-- Witnesses from GCH. -/
def gch := zfc ++ [high]

/-- The whole list, including the two groups which need extra hypotheses. -/
def core := gch ++ (bucketBRanksLit ++ bucketDRanksLit)

private def extras := newRanks ++
  ([high] ++ (bucketBRanksLit ++ bucketDRanksLit))

private theorem checks :
    (extras.map Rank8.key).Nodup ∧
    (zfcWitnessRanks.all fun r ↦ !(extras.map Rank8.key).contains r.key) = true ∧
    (extras.all fun r ↦ r.isDense && r.isZfcCore && r.isGchRule) = true := by
  decide +kernel

private theorem split_core : core = zfcWitnessRanks ++ extras := by
  simp only [core, gch, zfc, extras, List.append_assoc]

theorem core_nodup : core.Nodup := by
  rw [split_core]
  refine List.nodup_append.mpr
    ⟨zfcWitnessRanks_nodup, List.Nodup.of_map _ checks.1, ?_⟩
  intro x hx y hy e
  subst y
  have hn := List.all_eq_true.mp checks.2.1 x hx
  have hmem := List.mem_map_of_mem (f := Rank8.key) hy
  simp [hmem] at hn

private theorem valid {r : Rank8} (hr : r ∈ core) :
    r ∈ zfcCandidates ∧ r.isGchRule = true := by
  rw [split_core, List.mem_append] at hr
  rcases hr with h | h
  · obtain ⟨X, t, hi, ht, rfl⟩ := zfcWitnessRanks_realised h
    exact ⟨denseRank8_mem_zfcCandidates X,
      List.all_eq_true.mp zfcWitnessRanks_summary.2.2 _ h⟩
  · have ha := List.all_eq_true.mp checks.2.2 r h
    simp only [Bool.and_eq_true] at ha
    exact ⟨mem_zfcCandidates_of_valid r ha.1.1 ha.1.2, ha.2⟩

theorem zfc_length : zfc.length = 297 := by
  rw [zfc, List.length_append, zfcWitnessRanks_length]
  rfl

theorem gch_length : gch.length = 298 := by
  rw [gch, List.length_append, zfc_length]
  rfl

theorem core_length : core.length = 304 := by
  rw [core, List.length_append, gch_length]
  rfl

/-- In ZFC the four parts partition the candidate list exactly, independently of
the set-theoretic hypotheses that produce their witnesses. -/
theorem core_perm : core.Perm gchCandidates := by
  have hsub : core ⊆ gchCandidates := by
    intro r hr
    exact List.mem_filter.mpr (valid hr)
  exact (List.subperm_of_subset core_nodup hsub).perm_of_length_le
    (by rw [core_length, gchCandidates_length])

theorem gch_nodup : gch.Nodup := (List.nodup_append.mp core_nodup).1

theorem zfc_nodup : zfc.Nodup := (List.nodup_append.mp gch_nodup).1

theorem zfc_isChRule {r : Rank8} (hr : r ∈ zfc) : r.isChRule = true := by
  have h : r ∈ core := List.mem_append_left _ (List.mem_append_left _ hr)
  have hvalid := (valid h).2
  simp only [Bool.and_eq_true, Rank8.isGchRule, Rank8.isChRule] at hvalid ⊢
  exact hvalid.1.1.1.1.1.1

theorem zfc_realised {r : Rank8} (hr : r ∈ zfc) : Realised r := by
  rcases List.mem_append.mp hr with hr | hr
  · exact zfcWitnessRanks_realised hr
  rcases List.mem_cons.mp hr with rfl | hr
  · exact BranchCube.apexRank_realised
  rcases List.mem_cons.mp hr with rfl | hr
  · exact branchFortRank_realised
  rcases List.mem_cons.mp hr with rfl | hr
  · exact firstCountable_realised
  exact (List.mem_append.mp hr).elim RankedCube.ranks_realised IndependentCube.ranks_realised

theorem gch_realised (h : GCH.{0}) {r : Rank8} (hr : r ∈ gch) : Realised r := by
  rcases List.mem_append.mp hr with hr | hr
  · exact zfc_realised hr
  obtain rfl := List.mem_singleton.mp hr
  exact gchExtraRanks_realised h (by rw [gchExtraRanks_eq_lit]; decide)

theorem core_realised (h : GCH.{0}) (ht : ExistsHigherSouslinTrees123)
    (h₁ : ExistsBucketD1Witness) (h₂ : ExistsBucketD2Witness)
    {r : Rank8} (hr : r ∈ core) : Realised r := by
  rcases List.mem_append.mp hr with hr | hr
  · exact gch_realised h hr
  rcases List.mem_append.mp hr with hr | hr
  · exact bucketBRanks_realised h ht hr
  exact bucketDRanks_realised (ch_of_gch h) h₁ h₂ hr

/-- Exact classification under the conjunction of the additional hypotheses. -/
theorem realised_iff (h : GCH.{0}) (ht : ExistsHigherSouslinTrees123)
    (h₁ : ExistsBucketD1Witness) (h₂ : ExistsBucketD2Witness) {r : Rank8} :
    Realised r ↔ r ∈ gchCandidates := by
  constructor
  · rintro ⟨X, t, hi, hT, rfl⟩
    exact denseRank8_mem_gchCandidates X h
  · exact fun hr ↦ core_realised h ht h₁ h₂ (core_perm.mem_iff.mpr hr)

theorem zfc_lower : 297 ≤ realisedRows.ncard := by
  rw [← zfc_length]
  exact length_le_realisedRows_ncard zfc zfc_nodup (fun _ hr ↦ zfc_realised hr)

theorem gch_lower (h : GCH.{0}) : 298 ≤ realisedRows.ncard := by
  rw [← gch_length]
  exact length_le_realisedRows_ncard gch gch_nodup (fun _ hr ↦ gch_realised h hr)

private theorem extra_lower (h : GCH.{0}) (l : List Rank8)
    (hl : l.Sublist (bucketBRanksLit ++ bucketDRanksLit)) (he : ∀ r ∈ l, Realised r) :
    298 + l.length ≤ realisedRows.ncard := by
  rw [← gch_length, ← List.length_append]
  apply length_le_realisedRows_ncard _ (core_nodup.sublist (hl.append_left gch))
  intro r hr
  exact (List.mem_append.mp hr).elim (gch_realised h) (he r)

theorem higher_souslin_lower (h : GCH.{0}) (ht : ExistsHigherSouslinTrees123) :
    302 ≤ realisedRows.ncard :=
  extra_lower h bucketBRanksLit (List.sublist_append_left _ _) (fun _ ↦ bucketBRanks_realised h ht)

theorem first_countable_lower (h : GCH.{0}) (h₁ : ExistsBucketD1Witness)
    (h₂ : ExistsBucketD2Witness) : 300 ≤ realisedRows.ncard :=
  extra_lower h bucketDRanksLit (List.sublist_append_right _ _)
    (fun _ ↦ bucketDRanks_realised (ch_of_gch h) h₁ h₂)

/-- All 304 profiles simultaneously under the combined hypotheses. -/
theorem core_exact (h : GCH.{0}) (ht : ExistsHigherSouslinTrees123)
    (h₁ : ExistsBucketD1Witness) (h₂ : ExistsBucketD2Witness) :
    realisedRows.ncard = 304 := by
  refine le_antisymm (realisedRows_ncard_le_gch h) ?_
  rw [← core_length]
  exact length_le_realisedRows_ncard core core_nodup (fun _ ↦ core_realised h ht h₁ h₂)

assert_standard_axioms core_perm
assert_standard_axioms realised_iff
assert_standard_axioms zfc_lower
assert_standard_axioms firstCountable_realised
assert_standard_axioms gch_lower
assert_standard_axioms higher_souslin_lower
assert_standard_axioms first_countable_lower
assert_standard_axioms core_exact

end TopologyByExample.Cardinals.Coverage
