/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleMenger
import all TopologyByExample.Theorems.FreeSelectionWords
import all TopologyByExample.Theorems.CoverGames

/-!
# Indexed selections with frequent coverage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open CoverGames SelectionPrinciples

variable {Y : Type*} [TopologicalSpace Y] {ι : ℕ → Type*}

/-- Finite selections from indexed open covers, allowing a cover to contain
the full space. -/
theorem select_some (h : Wins .point .fin .sequence Y) (U : ∀ n, ι n → Set Y)
    (ho : ∀ n i, IsOpen (U n i)) (hc : ∀ n y, ∃ i, y ∈ U n i) :
    ∃ F : ∀ n, Finset (ι n), ∀ y, ∃ n, ∃ i ∈ F n, y ∈ U n i := by
  classical
  cases isEmpty_or_nonempty Y with
  | inl hy => exact ⟨fun _ ↦ ∅, fun y ↦ isEmptyElim y⟩
  | inr hy =>
    have hn (n : ℕ) : Nonempty (ι n) := (hc n (Classical.arbitrary Y)).nonempty
    have hu (n : ℕ) : Legal .point (range (U n)) := by
      refine ⟨range_nonempty _, ?_, fun h ↦ (h rfl).elim, ?_⟩
      · rintro _ ⟨i, rfl⟩
        exact ho n i
      rintro _ ⟨y, rfl⟩
      obtain ⟨i, hi⟩ := hc n y
      exact ⟨_, mem_range_self i, singleton_subset_iff.mpr hi⟩
    obtain ⟨V, hv, hw⟩ := select_range continuous_id h _ hu
    let F (n : ℕ) : Finset (Set Y) := (show (V n).Finite from (hv n).2).toFinset
    let w (n : ℕ) (W : Set Y) := Function.invFun (U n) W
    refine ⟨fun n ↦ (F n).image (w n), fun y ↦ ?_⟩
    obtain ⟨n, W, hm, hx⟩ := hw y
    refine ⟨n, w n W, Finset.mem_image.mpr ⟨W, by simpa [F] using hm, rfl⟩, ?_⟩
    rw [show U n (w n W) = W from Function.invFun_eq ((hv n).1 hm)]
    exact hx

/-- A Menger selection on each tail gives frequent coverage with finite choices. -/
theorem select_often (h : Wins .point .fin .sequence Y) (U : ∀ n, ι n → Set Y)
    (ho : ∀ n i, IsOpen (U n i)) (hc : ∀ n y, ∃ i, y ∈ U n i) :
    ∃ F : ∀ n, Finset (ι n), ∀ y, ∃ᶠ n in atTop, ∃ i ∈ F n, y ∈ U n i := by
  classical
  have step (k : ℕ) : ∃ F : ∀ n, Finset (ι n), ∀ y, ∃ n ≥ k, ∃ i ∈ F n, y ∈ U n i := by
    obtain ⟨G, hg⟩ := select_some h (ι := fun n ↦ ι (n + k))
      (fun n ↦ U (n + k)) (fun n ↦ ho _) (fun n ↦ hc _)
    let F (m : ℕ) : Finset (ι m) :=
      if h : k ≤ m then (Nat.sub_add_cancel h) ▸ G (m - k) else ∅
    refine ⟨F, fun y ↦ ?_⟩
    obtain ⟨n, hn⟩ := hg y
    refine ⟨n + k, Nat.le_add_left _ _, ?_⟩
    have hcast (m j : ℕ) (h : k ≤ m) (hj : m - k = j) (hjm : j + k = m) :
        F m = hjm ▸ G j := by
      subst j
      simp only [F, dite_eq_left h]
    rw [hcast (n + k) n (Nat.le_add_left _ _) (Nat.add_sub_cancel n k) rfl]
    exact hn
  choose F hf using step
  refine ⟨fun n ↦ (Finset.range (n + 1)).biUnion fun k ↦ F k n, fun y ↦ ?_⟩
  refine frequently_atTop.mpr fun k ↦ ?_
  obtain ⟨n, hn, i, hi, hx⟩ := hf k y
  exact ⟨n, hn, i, Finset.mem_biUnion.mpr
    ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), hi⟩, hx⟩

end TopologyByExample.MichaelScale
