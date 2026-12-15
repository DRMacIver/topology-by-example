/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerCore
public import TopologyByExample.Cardinals.LargePowerTree
public import TopologyByExample.Cardinals.IndependentSums
public import TopologyByExample.Cardinals.RankedCubeWitness
public import TopologyByExample.Cardinals.BranchSums
public import TopologyByExample.Cardinals.LargeContinuumBernstein

/-!
# Accounting for all Classic Six profiles allowed by GCH

All but one of the profiles allowed by GCH have witnesses in ZFC. One
first-countable space with the remaining profile suffices for equality
under GCH. That profile is realised under GCH by
`TopologyByExample.Cardinals.Coverage.smallDegree_of_gch`, so no further
hypothesis beyond GCH is needed.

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

/-- The order with more than continuum many isolated points and L = 𝔠. -/
def high : Rank8 := ⟨0, 1, 2, 2, 2, 1, 0, 2⟩

/-- First countable with c = L = 𝔠 and d = w = |X| strictly larger. -/
def smallDegree : Rank8 := ⟨0, 1, 1, 2, 2, 1, 0, 2⟩

/-- A single system of countable neighbourhoods suffices under CH. -/
theorem smallDegree_realised (h : (𝔠 : Cardinal.{0}) = aleph 1)
    (h₁ : ExistsBucketD1Witness) : Realised smallDegree := by
  obtain ⟨W⟩ := h₁
  refine ⟨BucketD1Space W, inferInstance, inferInstance, inferInstance, ?_⟩
  have hv := classicSixVec_bucketD1 h W
  let f : ℕ → Cardinal.{0} := fun i ↦ aleph i
  have hf : StrictMono f := fun _ _ hlt ↦ aleph_lt_aleph.mpr (by exact_mod_cast hlt)
  have he : classicEightVec (BucketD1Space W) =
      fun i ↦ f ((![0, 1, 1, 2, 2, 1, 0, 2] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · exact aleph_zero.symm
    · exact h.trans (by simp [f])
    · exact (congrFun hv 0).trans (by simp [f])
    · exact (congrFun hv 1).trans (by simp [f])
    · exact (congrFun hv 2).trans (by simp [f])
    · exact (congrFun hv 3).trans (by simp [f])
    · exact (congrFun hv 4).trans (by simp [f])
    · exact (congrFun hv 5).trans (by simp [f])
  rw [he, denseRank8_comp_strictMono hf]
  rfl

/-- Witnesses beyond the original 277 unconditional sums. -/
def newRanks := BranchCube.apexRank :: branchFortRank :: firstCountable :: high ::
  walkRank :: (RankedCube.ranks ++ IndependentCube.ranks ++ bucketBRanksLit)

/-- Profiles with unconditional witnesses. -/
def zfc : List Rank8 := zfcWitnessRanks ++ newRanks

/-- The whole list, including the remaining first-countable profile. -/
def core := zfc ++ [smallDegree]

private def extras := newRanks ++ [smallDegree]

private theorem checks :
    (extras.map Rank8.key).Nodup ∧
    (zfcWitnessRanks.all fun r ↦ !(extras.map Rank8.key).contains r.key) = true ∧
    (extras.all fun r ↦ r.isDense && r.isZfcCore && r.isGchRule) = true := by
  decide +kernel

private theorem split_core : core = zfcWitnessRanks ++ extras := by
  simp only [core, zfc, extras, List.append_assoc]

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

theorem zfc_length : zfc.length = 303 := by
  rw [zfc, List.length_append, zfcWitnessRanks_length]
  rfl

theorem core_length : core.length = 304 := by
  rw [core, List.length_append, zfc_length]
  rfl

/-- In ZFC the two parts partition the candidate list exactly, independently of
the set-theoretic hypotheses that produce their witnesses. -/
theorem core_perm : core.Perm gchCandidates := by
  have hsub : core ⊆ gchCandidates := by
    intro r hr
    exact List.mem_filter.mpr (valid hr)
  exact (List.subperm_of_subset core_nodup hsub).perm_of_length_le
    (by rw [core_length, gchCandidates_length])

theorem zfc_nodup : zfc.Nodup := (List.nodup_append.mp core_nodup).1

theorem zfc_isGchRule {r : Rank8} (hr : r ∈ zfc) : r.isGchRule = true :=
  (valid (List.mem_append_left _ hr)).2

theorem zfc_isChRule {r : Rank8} (hr : r ∈ zfc) : r.isChRule = true := by
  have hvalid := zfc_isGchRule hr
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
  rcases List.mem_cons.mp hr with rfl | hr
  · exact NodeTree.rank_realised
  rcases List.mem_cons.mp hr with rfl | hr
  · exact walkRank_realised
  rcases List.mem_append.mp hr with hr | hr
  · exact (List.mem_append.mp hr).elim RankedCube.ranks_realised IndependentCube.ranks_realised
  exact markedRanks_realised hr

theorem core_realised (h : Realised smallDegree) {r : Rank8} (hr : r ∈ core) :
    Realised r := by
  rcases List.mem_append.mp hr with hr | hr
  · exact zfc_realised hr
  rwa [List.mem_singleton.mp hr]

/-- Exact classification under GCH when the last profile is realised. -/
theorem realised_iff (h : GCH.{0}) (h₁ : Realised smallDegree) {r : Rank8} :
    Realised r ↔ r ∈ gchCandidates := by
  constructor
  · rintro ⟨X, t, hi, hT, rfl⟩
    exact denseRank8_mem_gchCandidates X h
  · exact fun hr ↦ core_realised h₁ (core_perm.mem_iff.mpr hr)

theorem zfc_lower : 303 ≤ realisedRows.ncard := by
  rw [← zfc_length]
  exact length_le_realisedRows_ncard zfc zfc_nodup (fun _ hr ↦ zfc_realised hr)

/-- Even without GCH the last profile would give a 304th example. -/
theorem core_lower (h : Realised smallDegree) : 304 ≤ realisedRows.ncard := by
  rw [← core_length]
  exact length_le_realisedRows_ncard core core_nodup (fun _ ↦ core_realised h)

/-- If the remaining profile is impossible, the other 303 exhaust the GCH list. -/
theorem exact_of_missing (h : GCH.{0}) (hm : ¬ Realised smallDegree) :
    realisedRows.ncard = 303 := by
  have hcover (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X] :
      denseRank8 (classicEightVec X) ∈ zfc := by
    have hmemb := core_perm.mem_iff.mpr (denseRank8_mem_gchCandidates X h)
    rcases List.mem_append.mp hmemb with hr | hr
    · exact hr
    exact (hm ⟨X, inferInstance, inferInstance, inferInstance, List.mem_singleton.mp hr⟩).elim
  refine le_antisymm ?_ zfc_lower
  calc
    realisedRows.ncard ≤ ((zfc.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard (realisedRows_subset_list zfc hcover) (Finset.finite_toSet _)
    _ = (zfc.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (zfc.map Rank8.row).length := List.toFinset_card_le _
    _ = 303 := by rw [List.length_map, zfc_length]

/-- The exact GCH count reduces to one first-countable space. -/
theorem core_exact (h : GCH.{0}) : realisedRows.ncard = 304 ↔ Realised smallDegree := by
  constructor
  · intro he
    by_contra hn
    exact absurd (he.symm.trans (exact_of_missing h hn)) (by decide)
  exact fun hr ↦ le_antisymm (realisedRows_ncard_le_gch h) (core_lower hr)

assert_standard_axioms core_perm
assert_standard_axioms realised_iff
assert_standard_axioms zfc_lower
assert_standard_axioms firstCountable_realised
assert_standard_axioms smallDegree_realised
assert_standard_axioms exact_of_missing
assert_standard_axioms core_exact

end TopologyByExample.Cardinals.Coverage
