/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailPrepared
public import TopologyByExample.Spaces.OrdinalTailCofinality
public import TopologyByExample.Spaces.ThinBranchSchedule
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# One-choice winning strategies for cofinality at most countable

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open CoverGames

variable {I : Type} [LinearOrder I] {k : Kind}

theorem finite_target {T : Set (Space I)} (h : k.target T) : T.Finite := by
  cases k with
  | point =>
    obtain ⟨x, rfl⟩ := h
    exact finite_singleton _
  | omega => exact h
  | compact =>
    have : CompactSpace T := isCompact_iff_compactSpace.mp h
    exact Set.finite_coe_iff.mp PSpace.finite_of_countablyCompactSpace

theorem map_target {T : Set (Space I)} (h : k.target T) (g : Space I → Space I) :
    k.target (g '' T) := by
  have hf := (finite_target h).image g
  cases k with
  | point =>
    obtain ⟨x, rfl⟩ := h
    exact ⟨g x, image_singleton⟩
  | omega => exact hf
  | compact => exact hf.isCompact

theorem aim (k : Kind) (U : Set (Set (Space I))) (T : Set (Space I)) :
    ∃ (V : Set (Space I)) (S : Set (WithTop I)), S.Countable ∧
      (Legal k U → V ∈ U) ∧ (Legal k U → k.target T → ∀ x ∈ T, box x S ⊆ V) := by
  by_cases hu : Legal k U
  · by_cases ht : k.target T
    · obtain ⟨V, hv, hs⟩ := hu.2.2.2 T ht
      choose! A ha hr using fun x hx ↦ basic
        ((hu.2.1 _ hv).mem_nhds (hs (show x ∈ T from hx)))
      refine ⟨V, ⋃ x ∈ T, A x, (finite_target ht).countable.biUnion ha,
        fun _ ↦ hv, fun _ _ x hx y hy ↦ hr x hx ?_⟩
      exact Agree.mono hy (subset_biUnion_of_mem hx)
    obtain ⟨V, hv⟩ := hu.1
    exact ⟨V, ∅, countable_empty, fun _ ↦ hv, fun _ h ↦ (ht h).elim⟩
  exact ⟨∅, ∅, countable_empty, fun h ↦ (hu h).elim, fun h ↦ (hu h).elim⟩

theorem Short.strategy [WellFoundedLT I] (h : Short I) (k : Kind) :
    Wins k .one .history (Space I) := by
  obtain ⟨C, hc, ht⟩ := h
  let P := prepared C
  have hp (S : Set (WithTop I)) (hs : S.Countable) : (P S).Countable :=
    prepared_countable hc hs
  have hm : Monotone P := prepared_mono
  choose V L hL hv hh using aim (I := I) k
  choose t ht' using requests (X := Space I)
  let F (U : ℕ → Set (Set (Space I))) (n : ℕ) :=
    V (U n) (t (P (record P L U n.unpair.1)) n.unpair.2)
  refine ⟨fun U n ↦ {F U n}, fun U W n he ↦ ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
  · have h : record P L U n.unpair.1 = record P L W n.unpair.1 :=
      record_history _ fun i hi ↦ he i (hi.le.trans (Nat.unpair_left_le _))
    simp only [F, he n le_rfl, h]
  · exact fun n ↦ ⟨singleton_subset_iff.mpr (hv _ _ (hu n)), _, rfl⟩
  intro S hS
  choose g hg he using prepared_match ht (record_mono (P := P) (L := L) (U := U))
  let T := g '' S
  have hT : k.target T := map_target hS g
  have hf := finite_target hT
  have hs : T ⊆ ⋃ n, P (record P L U n) := by
    rintro _ ⟨x, _, rfl⟩
    exact hg x
  obtain ⟨m, ha⟩ := finite_stage (S := fun n ↦ P (record P L U n))
    (hm.comp record_mono) hf hs
  obtain ⟨j, hj⟩ := ht' _ (hp _ (record_small hp hL m)) T hf ha
  let n := Nat.pair m j
  have eq : F U n = V (U n) T := by simp only [F, n, Nat.unpair_pair, hj]
  refine ⟨F U n, mem_iUnion.mpr ⟨n, rfl⟩, ?_⟩
  rw [eq]
  exact fun x hx ↦ hh _ _ (hu n) hT (g x) (mem_image_of_mem g hx)
    ((he x).symm.mono (record_includes hm (Nat.left_le_pair _ _) hf ha))

theorem strategic_iff [WellFoundedLT I] [Nonempty I] :
    Wins .point .fin .history (Space I) ↔ Short I :=
  ⟨fun h ↦ (covers I).1.mp (menger_lindelof h.selection), fun h ↦ (h.strategy .point).finite⟩

end TopologyByExample.OrdinalTail
