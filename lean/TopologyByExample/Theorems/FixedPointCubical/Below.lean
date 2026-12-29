/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Colour
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An odd test ray gives opposite colours

The value at the starting point differs from the value high above
the compact wall. Any connected set containing both points meets
the wall.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Seam
open scoped Topology

variable {S V Q T : Set Pt} {σ : Signs} {F : Pt → Bit} {x y a : Pt} {t : ℝ}

theorem Sphere.misses_start (h : Sphere id S) (ha : Fresh a) : a ∉ S := by
  intro hx
  exact lt_irrefl (a 2) (h.above id_sheet ha ⟨hx, fun _ _ ↦ rfl, le_rfl⟩)

theorem Colour.jump (hf : Colour S F) (h : Sphere id S) (ha : Fresh a)
    (ht : a 2 ≤ t) :
    Jump (fun u ↦ F (vertical a u)) t (t ∈ heights id a S) := by
  rw [mem_heights ht]
  simp only [id_eq, exists_eq_right]
  have hv := (continuous_vertical a).continuousAt (x := t)
  by_cases he : vertical a t ∈ S
  · obtain ⟨f, p, b, hi, hm, hh⟩ := hf.switch he
    have hu (i) (hu : f.uses i) : i = 2 :=
      ha.vertical h.orthogonal (vertical_mem ht) (hm.locus id_sheet hu)
    exact ((hi.jump (hm.here.mp he) hu a t he).add b).congr (hv.eventually hh)
  exact Jump.flat (hv.eventually (hf.flat he)) he

theorem Colour.final (hf : Colour S F) (hs : IsCompact S) (a : Pt) :
    ∃ b, ∀ᶠ t in atTop, F (vertical a t) = b := by
  obtain ⟨r, hr⟩ := hs.bddAbove_image (continuous_apply (2 : Axis)).continuousOn
  have hd : Disjoint (vertical a '' Ioi r) S := by
    apply disjoint_left.mpr
    rintro _ ⟨t, ht, rfl⟩ hx
    exact (show r < t from ht).not_ge (hr ⟨_, hx, vertical_height ..⟩)
  have h := (show IsPreconnected (Ioi r) from isPreconnected_Ioi).image (vertical a)
    (continuous_vertical a).continuousOn
  refine ⟨F (vertical a (r + 1)), ?_⟩
  filter_upwards [eventually_gt_atTop r] with t ht
  exact hf.constant h hd ⟨_, show r < r + 1 by linarith, rfl⟩ ⟨_, ht, rfl⟩

theorem Colour.above (hf : Colour S F) (h : Sphere id S) (ha : Fresh a) :
    ∀ᶠ t in atTop, F a = F (vertical a t) + parity id a S := by
  have hh (t) (ht : t ∈ heights id a S) : a 2 < t := by
    obtain ⟨x, hx, rfl⟩ := ht
    exact h.above id_sheet ha hx
  have hi : InjOn (fun x : Pt ↦ x 2) (hits id a S) := by
    intro x hx y hy he
    exact (vertical_eq (a := a) (b := x) hx.2).symm.trans
      ((congrArg (vertical a) he).trans (vertical_eq hy.2))
  have hv : Tendsto (vertical a) (𝓝 (a 2)) (𝓝 a) := by
    simpa only [vertical_start] using (continuous_vertical a).tendsto (a 2)
  obtain ⟨b, hb⟩ := hf.final h.compact a
  have ht := jump_count ((h.finite_hits id_sheet ha).image (fun x : Pt ↦ x 2)) hh
    (hv.eventually (hf.flat (h.misses_start ha))) hb (fun _ hh ↦ hf.jump h ha hh)
  rw [hi.ncard_image] at ht
  filter_upwards [hb] with t he
  rw [he]
  exact ht

theorem Sphere.separates (h : Sphere id S) (ha : Fresh a) (ho : parity id a S ≠ 0) :
    ∀ᶠ t in atTop, ∀ T : Set Pt, IsPreconnected T → a ∈ T → Cubical.vertical a t ∈ T →
      (T ∩ S).Nonempty := by
  obtain ⟨F, hf⟩ := h.colour
  filter_upwards [hf.above h ha] with t ht T hT hx hy
  rw [← not_disjoint_iff_nonempty_inter]
  intro hd
  rw [hf.constant hT hd hx hy] at ht
  exact ho (add_left_cancel ((add_zero _).trans ht)).symm

assert_standard_axioms Sphere.separates

end TopologyByExample.FixedPointIndex.Cubical
