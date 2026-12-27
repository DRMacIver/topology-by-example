/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleSelection

/-!
# The bounded image test for selections along a filter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open CoverGames SelectionPrinciples

variable {U : Filter ℕ} {X : Type*} [TopologicalSpace X]

/-- Maps with open coordinate sublevels admit pointwise bounds modulo the filter. -/
def BoundedAlong (U : Filter ℕ) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : X → ℕ → ℕ, (∀ n k, IsOpen {x | f x n ≤ k}) →
    ∃ g, ∀ x, f x ≤ᶠ[U] g

theorem Chooses.bounded (h : Chooses U X) : BoundedAlong U X := by
  intro f hf
  obtain ⟨F, hF⟩ := h.select (fun n k ↦ {x | f x n ≤ k}) hf
    (fun n x ↦ ⟨f x n, show f x n ≤ f x n from le_rfl⟩)
  refine ⟨fun n ↦ (F n).sup id, fun x ↦ ?_⟩
  filter_upwards [hF x] with n ⟨k, hk, hx⟩
  exact (show f x n ≤ k from hx).trans (Finset.le_sup (f := id) hk)

theorem BoundedAlong.chooses [LindelofSpace X] (h : BoundedAlong U X) : Chooses U X := by
  classical
  intro ι V ho hc
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨fun _ ↦ ∅, fun x ↦ isEmptyElim x⟩
  | inr he =>
    have hn (n : ℕ) : Nonempty (ι n) := (hc n he.some).nonempty
    choose v hv using fun n ↦ isLindelof_univ.indexed_countable_subcover (V n) (ho n)
      (fun x _ ↦ mem_iUnion.mpr (hc n x))
    obtain ⟨f, hf, hx⟩ := sublevels (U := fun n k ↦ V n (v n k))
      (fun n k ↦ ho n _) (fun n x ↦ mem_iUnion.mp (hv n (mem_univ x)))
    obtain ⟨g, hg⟩ := h f hf
    refine ⟨fun n ↦ (Finset.range (g n + 1)).image (v n), fun x ↦ ?_⟩
    filter_upwards [hg x] with n hn
    exact ⟨_, Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)), hx x n⟩

theorem chooses_iff [U.NeBot] : Chooses U X ↔ LindelofSpace X ∧ BoundedAlong U X :=
  ⟨fun h ↦ ⟨menger_lindelof h.menger, h.bounded⟩, fun ⟨_, hb⟩ ↦ hb.chooses⟩

end TopologyByExample.MichaelScale
