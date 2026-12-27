/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchHistory
public import TopologyByExample.Spaces.ThinBranchStability
public import TopologyByExample.Theorems.MengerStabilityNetwork
import all TopologyByExample.Theorems.CoverGames

/-!
# Countable lists are necessary for a Menger strategy

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open CoverGames MengerStability

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

theorem listed_of_win (h : Wins .point .fin .history (Space B)) : Listed B := by
  have : LindelofSpace (Space B) := menger_lindelof h.selection
  have hb := lindelof_iff.mp this
  have hX : Nonempty (Space B) := ⟨⟨∅, span_zero⟩⟩
  obtain ⟨F, hF, hw⟩ := h.out
  have hc (n : ℕ) (p : Run (Space B)) : IsCompact (SatE.kset F p.val n) :=
    SatE.isCompact_kset hX (fun U hU ↦ (hw U hU).1) (fun i _ ↦ p.property i)
  choose G hs ht using options F
  let d : Run (Space B) := ⟨fun _ ↦ range (fun _ : Space B ↦ Set.univ),
    fun _ ↦ SatE.legal_range hX (fun _ ↦ isOpen_univ) (fun _ ↦ mem_univ _)⟩
  let L (t : Node I) := ⋃ n : ℕ, ⋃ p ∈ histories d G n t, caught (SatE.kset F p.val n)
  refine ⟨L, fun t ↦ countable_iUnion fun n ↦ (histories_countable hs d n t).biUnion
    fun p _ ↦ caught_countable hb (hc n p), ?_⟩
  intro x hx
  let b : B := ⟨x, hx⟩
  by_contra! hn
  have step (n m : ℕ) (p : Run (Space B)) (hp : p ∈ histories d G n (seg x m)) :
      ∃ j ≥ m, ∃ q ∈ G n p (seg x j), Avoids F (branch b) n p q := by
    have hnc : x ∉ caught (SatE.kset F p.val n) :=
      fun h ↦ hn m (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨_, hp, h⟩⟩)
    obtain ⟨j, hj, hdis⟩ := missing_patch (hc n p) b hnc m
    exact ⟨j, hj, ht n p _ hdis _ (path_patch b j)⟩
  obtain ⟨u, hu⟩ := following step
  let V (i : ℕ) := (u (i + 1)).val i
  obtain ⟨A, ha, hxA⟩ := (hw V (fun i ↦ (u (i + 1)).property i)).2
    {branch b} ⟨branch b, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  have he := hF V (u (n + 1)).val n (fun i hi ↦ diagonal hu n i hi)
  exact (hu n).2 ⟨A, he ▸ hn, hxA rfl⟩

/-- A regular space with a winning Menger strategy is stable at every infinite weight. -/
theorem stable_of_win {X : Type} [TopologicalSpace X] [RegularSpace X]
    (h : Wins .point .fin .history X) (κ : Cardinal.{0}) : Stable X κ := by
  rintro Y _ _ f hc hs ⟨Z, _, g, _, hg, hb, hw⟩
  exact (image_network h hc hs hb.1 (hg.comp hc)).trans
    ((Cardinals.networkWeight_le_weight _).trans hw)

theorem no_win [Infinite I] (h : #I < #B) : ¬Wins .point .fin .history (Space B) :=
  fun hw ↦ h.not_ge ((stable_iff le_rfl).mp (stable_of_win hw _))

end TopologyByExample.ThinBranch
