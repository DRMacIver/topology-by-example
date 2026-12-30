/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Window
public import TopologyByExample.Theorems.HalfLineBridges.Windows

/-!
# Adding a single bridge by an open real interval

Each bridge has a chart that adds just one point to the old part.
Its two sides are contractible and lie entirely in the old part.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

open HalfLineBridges.Bands

/-- One interval patch and the two sides on which it meets the old part. -/
theorem pieces (b : I × ℕ) :
    ∃ A : Addition (range D.base), D.joint b ∈ A.body.set ∧
      (∀ y ∈ A.body.set, y ∈ range D.base ∨ y = D.joint b) ∧
      (∀ y ∈ A.body.set, y ∈ range D.base ↔ y ∈ A.left.set ∨ y ∈ A.right.set) := by
  obtain ⟨a, c, ha, hc, hi⟩ := D.window b
  have hl : Ioo a 0 ⊆ Ioo a c := Ioo_subset_Ioo_right hc.le
  have hr : Ioo 0 c ⊆ Ioo a c := Ioo_subset_Ioo_left ha.le
  let chart {l r : ℝ} (h : l < r) (hs : Ioo l r ⊆ Ioo a c) :=
    Patch.window (Ioo l r) isOpen_Ioo (convex_Ioo _ _) (nonempty_Ioo.mpr h)
      (D.cross b) (hi.mono hs) (fun t _ ↦ D.map_cross b t)
  have left_old : D.cross b '' Ioo a 0 ⊆ range D.base := by
    rintro _ ⟨t, ht, rfl⟩
    exact ⟨_, (D.left b ht.2).symm⟩
  have right_old : D.cross b '' Ioo 0 c ⊆ range D.base := by
    rintro _ ⟨t, ht, rfl⟩
    exact ⟨_, (D.right b ht.1).symm⟩
  refine ⟨⟨chart (ha.trans hc) (Subset.refl _), chart ha hl, chart hc hr, ?_,
    union_subset (image_mono hl) (image_mono hr), ?_, ?_⟩, ⟨0, ⟨ha, hc⟩, D.cross_zero b⟩, ?_, ?_⟩
  · refine disjoint_left.mpr ?_
    rintro _ ⟨t, ht, rfl⟩ ⟨u, hu, h⟩
    exact (lt_trans ht.2 hu.1).ne (hi (hl ht) (hr hu) h.symm)
  · obtain ⟨t, ht⟩ := nonempty_Ioo.mpr ha
    exact ⟨_, mem_image_of_mem _ ht, left_old (mem_image_of_mem _ ht)⟩
  · obtain ⟨t, ht⟩ := nonempty_Ioo.mpr hc
    exact ⟨_, mem_image_of_mem _ ht, right_old (mem_image_of_mem _ ht)⟩
  · rintro _ ⟨t, ht, rfl⟩
    rcases lt_trichotomy t 0 with h | rfl | h
    · exact Or.inl ⟨_, (D.left b h).symm⟩
    · exact Or.inr (D.cross_zero b)
    exact Or.inl ⟨_, (D.right b h).symm⟩
  rintro _ ⟨t, ht, rfl⟩
  refine ⟨?_, (union_subset left_old right_old ·)⟩
  rintro ⟨y, hy⟩
  rcases lt_trichotomy t 0 with h | rfl | h
  · exact Or.inl ⟨t, ⟨ht.1, h⟩, rfl⟩
  · exact (D.apart y b (hy.trans (D.cross_zero b))).elim
  exact Or.inr ⟨t, ⟨h, ht.2⟩, rfl⟩

end Rows

end TopologyByExample.LineBridges
