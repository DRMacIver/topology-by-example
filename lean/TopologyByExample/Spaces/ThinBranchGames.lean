/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchAim
public import TopologyByExample.Spaces.ThinBranchSchedule
public import TopologyByExample.Spaces.ThinBranchNecessary
import all TopologyByExample.Theorems.CoverGames

/-!
# One-choice strategies from countable lists

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open CoverGames

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

/-- One response in each inning suffices for all three types of targets. -/
theorem Listed.win (h : Listed B) (k : Kind) : Wins k .one .history (Space B) := by
  obtain ⟨D, hd, hb⟩ := h
  let P := pool B D
  have hp (S : Set I) (hs : S.Countable) : (P S).Countable := pool_small hd hs
  have hm : Monotone P := fun _ _ h ↦ pool_mono h
  choose V L hc hv hh using aim (B := B) k
  choose t ht using requests (X := Space B)
  let F (U : ℕ → Set (Set (Space B))) (n : ℕ) :=
    V (U n) (t (P (record P L U n.unpair.1)) n.unpair.2)
  refine ⟨fun U n ↦ {F U n}, fun U W n he ↦ ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
  · have h : record P L U n.unpair.1 = record P L W n.unpair.1 :=
      record_history _ fun i hi ↦ he i (hi.le.trans (Nat.unpair_left_le _))
    simp only [F, he n le_rfl, h]
  · exact fun n ↦ ⟨singleton_subset_iff.mpr (hv _ _ (hu n)), _, rfl⟩
  intro S hS
  choose g hg he using pool_match hb (record_mono (P := P) (L := L) (U := U))
  let T := g '' S
  have hT : k.target T := map_target hS g
  have hf := finite_target hT
  have hs : T ⊆ ⋃ n, P (record P L U n) := by
    rintro _ ⟨x, _, rfl⟩
    exact hg x
  obtain ⟨m, ha⟩ := finite_stage (S := fun n ↦ P (record P L U n))
    (hm.comp record_mono) hf hs
  obtain ⟨j, hj⟩ := ht _ (hp _ (record_small hp hc m)) T hf ha
  let n := Nat.pair m j
  have eq : F U n = V (U n) T := by simp only [F, n, Nat.unpair_pair, hj]
  refine ⟨F U n, mem_iUnion.mpr ⟨n, rfl⟩, ?_⟩
  rw [eq]
  exact fun x hx ↦ hh _ _ (hu n) hT (g x) (mem_image_of_mem g hx)
    ((he x).symm.mono (over_mono (record_includes hm (Nat.left_le_pair _ _) hf ha)))

theorem strategic_iff : Wins .point .fin .history (Space B) ↔ Listed B :=
  ⟨listed_of_win, fun h ↦ (h.win .point).finite⟩

end TopologyByExample.ThinBranch
