/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RetractGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Pulling the point game back along a continuous map

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample

namespace CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {m : Memory}

/-- A player on the target can cover a given continuous image, with
exactly the same memory as on the domain. -/
theorem Wins.cover_range (h : Wins .point .fin m Y) {f : Y → X} (hf : Continuous f) :
    ∃ G : (ℕ → Set (Set X)) → ℕ → Set (Set X),
      (∀ U V n, (∀ i, m.sees n i → U i = V i) → G U n = G V n) ∧
      ∀ U, (∀ n, Legal .point (U n)) →
        (∀ n, G U n ⊆ U n ∧ (G U n).Finite) ∧
        ∀ y, ∃ n, ∃ u ∈ G U n, f y ∈ u := by
  obtain ⟨F, hF, hw⟩ := h.out
  let T (U : Set (Set X)) := preimage f '' U
  have legal (U : Set (Set X)) (hu : Legal .point U) : Legal .point (T U) := by
    refine ⟨hu.1.image _, ?_, fun h' ↦ (h' rfl).elim, ?_⟩
    · rintro _ ⟨u, hm, rfl⟩
      exact (hu.2.1 _ hm).preimage hf
    rintro _ ⟨x, rfl⟩
    obtain ⟨u, hm, hx⟩ := hu.2.2.2 {f x} ⟨_, rfl⟩
    exact ⟨_, mem_image_of_mem _ hm, singleton_subset_iff.mpr
      (show f x ∈ u from singleton_subset_iff.mp hx)⟩
  choose! R hr he using fun U v (hv : v ∈ T U) ↦
    (show ∃ u ∈ U, f ⁻¹' u = v from hv)
  refine ⟨fun U n ↦ R (U n) '' F (T ∘ U) n, fun U V n hn ↦ ?_, fun U hu ↦ ?_⟩
  · have ha : U n = V n := hn n (by cases m <;> simp [Memory.sees])
    dsimp only
    rw [ha, hF (T ∘ U) (T ∘ V) n fun i hi ↦ congrArg T (hn i hi)]
  obtain ⟨hs, hc⟩ := hw (T ∘ U) (fun i ↦ legal _ (hu i))
  refine ⟨fun i ↦ ⟨image_subset_iff.mpr (fun _ ht ↦ hr _ _ ((hs i).1 ht)),
    Set.Finite.image _ (hs i).2⟩, fun y ↦ ?_⟩
  obtain ⟨v, hv, hy⟩ := hc {y} ⟨_, rfl⟩
  obtain ⟨n, hm⟩ := mem_iUnion.mp hv
  refine ⟨n, _, mem_image_of_mem _ hm, ?_⟩
  change y ∈ f ⁻¹' R (U n) v
  rw [he _ _ ((hs n).1 hm)]
  exact singleton_subset_iff.mp hy

end CoverGames

end TopologyByExample
