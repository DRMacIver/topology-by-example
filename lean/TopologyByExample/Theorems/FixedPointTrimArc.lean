/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStripCoordinates
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.Linarith

/-!
# Trimming an arc at its extreme fixed points

When all the fixed points lie on a horizontal segment and at least
two points are fixed, an affine change of chart puts the extreme
fixed points at the ends of the unit segment. The new segment is
a subset of the old one and the chart image is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] {e : Space n → X}

private theorem subsegment_chart (he : IsOpenEmbedding e) {u v : I} (huv : u < v) :
    ∃ f : Space n → X, IsOpenEmbedding f ∧ range f = range e ∧
      bottom f 0 = bottom e u ∧ bottom f 1 = bottom e v ∧
      range (bottom f) = bottom e '' Icc u v := by
  let r := (v : ℝ) - u
  have hr : 0 < r := sub_pos.mpr huv
  let D : Space n ≃ₜ Space n :=
    (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addRight (u, 0, 0))
  have hD (s : I) : bottom (e ∘ D) s = e (r * s.val + u, 0, 0) := by
    change e (r • ((s.val, 0, 0) : Space n) + (u.val, 0, 0)) = _
    simp
  refine ⟨e ∘ D, he.comp D.isOpenEmbedding, ?_, ?_, ?_, ?_⟩
  · rw [range_comp, D.surjective.range_eq, image_univ]
  · rw [hD]
    simp [bottom]
  · rw [hD]
    simp [r, bottom]
  · ext x
    constructor
    · rintro ⟨s, rfl⟩
      have h₁ : u.val ≤ r * s.val + u := le_add_of_nonneg_left (mul_nonneg hr.le s.property.1)
      have h₂ : r * s.val + u ≤ v := by
        linarith only [mul_le_of_le_one_right hr.le s.property.2, show r = v.val - u by rfl]
      exact ⟨⟨_, u.property.1.trans h₁, h₂.trans v.property.2⟩, ⟨h₁, h₂⟩, (hD _).symm⟩
    · rintro ⟨s, ⟨hus, hsv⟩, rfl⟩
      let t : I := ⟨(s.val - u) / r, div_nonneg (sub_nonneg.mpr hus) hr.le,
        (div_le_one hr).mpr (sub_le_sub (show s.val ≤ v.val from hsv) le_rfl)⟩
      have ht : r * t.val + u = s := by
        change r * ((s.val - u) / r) + u = _
        rw [mul_div_cancel₀ _ hr.ne', sub_add_cancel]
      exact ⟨t, (hD t).trans (congrArg (fun a ↦ e (a, 0, 0)) ht)⟩

/-- If an arc contains at least two fixed points, trim it so that
both ends are fixed and all fixed points on the arc are retained. -/
theorem trim_chart (he : IsOpenEmbedding e) {h : X → X} (hh : Continuous h)
    (hfix : ∀ x, h x = x → x ∈ range (bottom e))
    (hm : ¬{x | h x = x}.Subsingleton) :
    ∃ f : Space n → X, IsOpenEmbedding f ∧ range f = range e ∧
      h (bottom f 0) = bottom f 0 ∧ h (bottom f 1) = bottom f 1 ∧
      range (bottom f) ⊆ range (bottom e) ∧
      ∀ x, h x = x → x ∈ range (bottom f) := by
  obtain ⟨x, hx, y, hy, hn⟩ := Set.not_subsingleton_iff.mp hm
  obtain ⟨s, rfl⟩ := hfix _ hx
  obtain ⟨t, rfl⟩ := hfix _ hy
  let S := {s | h (bottom e s) = bottom e s}
  have hc := (bottom_lines he).embedding.continuous
  have hS : IsCompact S := (isClosed_eq (hh.comp hc) hc).isCompact
  obtain ⟨u, hu⟩ := hS.exists_isLeast ⟨s, hx⟩
  obtain ⟨v, hv⟩ := hS.exists_isGreatest ⟨s, hx⟩
  have huv : u < v := by
    apply lt_of_le_of_ne (hu.2 hv.1)
    intro heq
    have hst : s = t := le_antisymm ((hv.2 hx).trans (heq ▸ hu.2 hy))
      ((hv.2 hy).trans (heq ▸ hu.2 hx))
    exact hn (congrArg _ hst)
  obtain ⟨f, hf, heq, h₀, h₁, hs⟩ := subsegment_chart he huv
  refine ⟨f, hf, heq, h₀.symm ▸ hu.1, h₁.symm ▸ hv.1, ?_, fun x h ↦ ?_⟩
  · rw [hs]
    exact image_subset_range _ _
  obtain ⟨w, rfl⟩ := hfix _ h
  rw [hs]
  exact mem_image_of_mem _ (show w ∈ Icc u v from ⟨hu.2 h, hv.2 h⟩)

end TopologyByExample.FixedPointIndex.ChartStrip
