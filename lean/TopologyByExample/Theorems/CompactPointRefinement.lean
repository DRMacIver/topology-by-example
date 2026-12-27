/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointCompactFinite
public import Mathlib.SetTheory.Cardinal.Order

/-!
# A countable union of point-finite open families from trapping bounds

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X] {B : Bounds X}

theorem Bounds.refine_assigned (hl : B.Late) {V : X → Set X}
    (ho : ∀ x, IsOpen (V x)) (hm : ∀ x, x ∈ V x) (a : X → ℕ)
    (ha : ∀ x, ∀ y ∈ V x, x ∈ B.atPoint (a x) y) :
    ∃ F : ℕ → Set (Set X), (∀ n, F n ⊆ range V ∧
      ∀ y, {U ∈ F n | y ∈ U}.Finite) ∧ ⋃ n, ⋃₀ F n = univ := by
  classical
  let _ : LinearOrder X := linearOrderOfSTO WellOrderingRel
  have : WellFoundedLT X := IsWellOrder.wf (r := WellOrderingRel)
  obtain ⟨D, hd⟩ := B.order ho hm
  obtain ⟨r, hr⟩ := hd.numbering hl
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × ℕ)
  let T (n : ℕ) := {x | a x = (e n).1 ∧ ∃ i, x ∈ D i ∧ r i x = (e n).2}
  refine ⟨fun n ↦ V '' T n, fun n ↦ ⟨image_subset_range _ _, ?_⟩, ?_⟩
  · intro y
    refine ((hr (e n).2 _ (B.compact (e n).1 y)).image V).subset ?_
    rintro _ ⟨⟨x, ⟨hx, hi⟩, rfl⟩, hy⟩
    exact ⟨x, ⟨hx ▸ ha x y hy, hi⟩, rfl⟩
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨i, hi⟩ := hd.cover y
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp hi
  obtain ⟨n, hn⟩ := he (a x, r i x)
  exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr
    ⟨_, ⟨x, by unfold T; rw [hn]; exact ⟨rfl, i, hx, rfl⟩, rfl⟩, hxy⟩⟩

end TopologyByExample.CompactPoint
