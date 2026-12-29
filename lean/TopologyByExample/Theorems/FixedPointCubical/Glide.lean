/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Flatten
public import TopologyByExample.Theorems.FixedPointCubical.Shear

/-!
# Displacements along the wall of the model

Translate in the tangent plane after straightening the wall. Both the
forward and inverse ambient changes are finite affine selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Sweep
open scoped Topology

namespace Apex

variable (A : Apex) {x y : Pt} {i : Axis} {b : Bits} {t : ℝ}

variable {S O K : Set Pt} {c v : Pt}

theorem displace (hk : IsCompact K) (ho : IsOpen O)
    (hm : ∀ x ∈ O, x ∈ S ↔ A.mask.wall (dir c x))
    (ht : ∀ x ∈ K, ∀ t ∈ Icc (0 : ℝ) 1, x + t • v ∈ O ∩ S) :
    ∃ g : Pt ≃ₜ Pt, Slide O S g ∧ (∀ x ∈ K, g x = x + v) ∧
      ∀ x, (∀ t ∈ Icc (0 : ℝ) 1, A.mask.wall (dir c (x + t • v))) →
        ∃ t ∈ Icc (0 : ℝ) 1, g x = x + t • v := by
  have hw (x) (hx : x ∈ K) (t) (hu : t ∈ Icc (0 : ℝ) 1) :
      A.mask.wall (dir c (x + t • v)) :=
    (hm _ (ht x hx _ hu).1).mp (ht x hx _ hu).2
  have hw' (x) (hx : x ∈ K) : A.mask.wall (dir c x) := by
    simpa using hw x hx 0 ⟨le_rfl, zero_le_one⟩
  let f := A.chart c
  have hs : ∀ y ∈ f '' K, ∀ t ∈ Icc (0 : ℝ) 1, y + t • A.project v ∈ f.symm ⁻¹' O := by
    rintro _ ⟨x, hx, rfl⟩ t hu
    change f.symm (A.chart c x + t • A.project v) ∈ O
    rw [← A.chart_track _ (hw' x hx) (hw x hx _ hu)]
    exact f.symm_apply_apply _ ▸ (ht x hx t hu).1
  obtain ⟨h, hh, he, hr⟩ := Adjustment.displace (hk.image f.continuous)
    (ho.preimage f.symm.continuous) hs
  let g := (f.trans h).trans f.symm
  have hg : Adjustment O g := hh.conjugate (A.chart_rules c).symm
  have eg (x) : A.chart c (g x) = h (A.chart c x) := f.apply_symm_apply _
  refine ⟨g, ⟨hg, fun x ↦ ?_⟩, fun x hx ↦ ?_, fun x h ↦ ?_⟩
  · by_cases hx : x ∈ O
    · obtain ⟨t, -, et⟩ := hr (A.chart c x)
      rw [hm _ (hg.support.maps hx), hm x hx, A.chart_plane, A.chart_plane, eg, et,
        A.num_tangent]
    rw [hg.support.fix hx]
  · apply (A.chart c).injective
    have e := A.chart_track _ (hw' x hx) (hw x hx 1 ⟨zero_le_one, le_rfl⟩)
    rw [eg, he _ (mem_image_of_mem f hx)]
    simpa using e.symm
  · obtain ⟨t, ht, et⟩ := hr (A.chart c x)
    have hx : A.mask.wall (dir c x) := by simpa using h 0 ⟨le_rfl, zero_le_one⟩
    refine ⟨t, ht, (A.chart c).injective ?_⟩
    rw [eg, et, A.chart_track _ hx (h _ ht)]

end Apex

end TopologyByExample.FixedPointIndex.Cubical
