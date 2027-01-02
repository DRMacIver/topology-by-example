/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Subbase

/-!
# Point games from a local family of tests

Play in a fixed neighbourhood S and guard each test containing x as
soon as a reply violates it. We only need countably many guards per
reply in S. A guard may be smaller than any of the tests it protects.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.ScottGame

variable {X : Type} [TopologicalSpace X]

/-- A sufficient condition for winning at x, using guards for previous replies. -/
theorem local_game {x : X} {S : Set X} (ho : IsOpen S) (hx : x ∈ S)
    (guard : X → ℕ → Set X) (hg : ∀ y n, IsOpen (guard y n) ∧ x ∈ guard y n)
    (hw : ∀ z : ℕ → X, (∀ n, z n ∈ S) →
      (∀ i k, ∀ᶠ n in atTop, z n ∈ guard (z i) k) → Tendsto z atTop (𝓝 x)) :
    WinsAround {x} := by
  let u : Moves X := fun n a ↦ S ∩ ⋂ i, ⋂ j ∈ Finset.range n, guard (a i) j
  refine ⟨u, fun n a ↦ ⟨ho.inter (isOpen_iInter_of_finite fun _ ↦
    isOpen_biInter_finset fun _ _ ↦ (hg _ _).1), singleton_subset_iff.mpr
    ⟨hx, mem_iInter.mpr fun _ ↦ mem_iInter₂.mpr fun _ _ ↦ (hg _ _).2⟩⟩, ?_⟩
  intro z hz V hv h
  apply Filter.Tendsto.eventually (hw z (fun n ↦ (hz n).1) _)
    (hv.eventually_mem (singleton_subset_iff.mp h))
  intro i k
  filter_upwards [eventually_gt_atTop i, eventually_gt_atTop k] with n hi hk
  exact mem_iInter₂.mp (mem_iInter.mp (hz n).2 ⟨i, hi⟩) k (Finset.mem_range.mpr hk)

/-- Each listed test needs guarding at most once. -/
theorem local_tests {x : X} {S : Set X} (ho : IsOpen S) (hx : x ∈ S)
    (B : Set (Set X)) (hb : ∀ V ∈ B, IsOpen V ∧ x ∈ V)
    (hc : ∀ y ∈ S, {V ∈ B | y ∉ V}.Countable)
    (hw : ∀ z : ℕ → X, (∀ n, z n ∈ S) →
      (∀ V ∈ B, ∀ᶠ n in atTop, z n ∈ V) → Tendsto z atTop (𝓝 x)) :
    WinsAround {x} := by
  let C y := insert univ {V ∈ B | y ∈ S ∧ y ∉ V}
  have hC (y) : (C y).Countable := by
    apply Set.Countable.insert
    by_cases h : y ∈ S
    · simpa only [h, true_and] using hc y h
    simp [h]
  choose g he using fun y ↦ (hC y).exists_eq_range (insert_nonempty _ _)
  apply local_game ho hx g
  · intro y n
    have h : g y n ∈ C y := he y ▸ mem_range_self n
    exact h.elim (fun e ↦ e.symm ▸ ⟨isOpen_univ, mem_univ _⟩) (fun h ↦ hb _ h.1)
  intro z hz hg
  apply hw z hz
  intro V hv
  by_cases h : ∀ n, z n ∈ V
  · exact Eventually.of_forall h
  obtain ⟨n, hn⟩ := not_forall.mp h
  have e : V ∈ C (z n) := Or.inr ⟨hv, hz n, hn⟩
  obtain ⟨k, rfl⟩ := (he _ ▸ e : V ∈ range (g (z n)))
  exact hg n k

end TopologyByExample.ScottGame
