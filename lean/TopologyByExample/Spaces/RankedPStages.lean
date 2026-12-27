/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPSizes

/-!
# Closure along a well order

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {I R : Type} [LinearOrder R] [WellFoundedLT R]
  {f : Set I → Set I}

/-- At each stage adjoin one application of the rule to the accumulated coordinates. -/
def stage (f : Set I → Set I) : R → Set I :=
  WellFoundedLT.fix fun r g ↦
    let S := ⋃ s : Iio r, g s.val s.property
    S ∪ f S

/-- The coordinates collected before a given stage. -/
def before (f : Set I → Set I) (r : R) := ⋃ s : Iio r, stage f s.val

theorem stage_eq (r : R) : stage f r = before f r ∪ f (before f r) := by
  unfold stage before
  rw [WellFoundedLT.fix_eq]
  rfl

theorem stage_prior {r s : R} (h : s < r) : stage f s ⊆ before f r :=
  subset_iUnion (fun t : Iio r ↦ stage f t.val) ⟨s, h⟩

theorem stage_mono : Monotone (stage f : R → Set I) := by
  intro s r h
  rcases h.eq_or_lt with he | hl
  · exact he ▸ Subset.rfl
  rw [stage_eq r]
  exact (stage_prior hl).trans subset_union_left

theorem stage_bound (hr : ∀ r : R, #(Iio r) ≤ 𝔠)
    (hf : ∀ S : Set I, #S ≤ 𝔠 → #(f S) ≤ 𝔠) (r : R) : #(stage f r) ≤ 𝔠 := by
  induction r using WellFoundedLT.induction with
  | ind r ih =>
    rw [stage_eq]
    have hs : #(before f r) ≤ 𝔠 := family_le (hr r) fun t ↦ ih t.val t.property
    exact union_le hs (hf _ hs)

theorem stage_capture {K : Set I} (h : K ⊆ ⋃ r : R, stage f r)
    (hb : ∀ g : K → R, ∃ r, ∀ i, g i < r) : ∃ r : R, K ⊆ before f r := by
  choose g hg using fun i : K ↦ mem_iUnion.mp (h i.property)
  obtain ⟨r, hr⟩ := hb g
  exact ⟨r, fun i hi ↦ stage_prior (hr ⟨i, hi⟩) (hg ⟨i, hi⟩)⟩

end TopologyByExample.RankedP
