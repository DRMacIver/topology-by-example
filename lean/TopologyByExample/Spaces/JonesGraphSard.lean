/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Function.Jacobian
public import Mathlib.Analysis.Calculus.Deriv.Inv

/-!
# Small regular values in one dimension

The fixed-dimensional Sard lemma suffices even for a function
defined by division with singularities. We use only those points
where a derivative exists.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.JonesGraph

theorem regular_value (f : ℝ → ℝ) {U : Set ℝ} (h : U ∈ 𝓝 0) :
    ∃ t ∈ U, ∀ x : ℝ, f x = t → ¬HasDerivAt f 0 x := by
  let S := {x | HasDerivAt f 0 x}
  have hd (x) (hx : x ∈ S) : HasFDerivWithinAt f (0 : ℝ →L[ℝ] ℝ) S x := by
    have hx' : HasDerivAt f 0 x := hx
    simpa using hx'.hasFDerivAt.hasFDerivWithinAt (s := S)
  have hz : volume (f '' S) = 0 :=
    addHaar_image_eq_zero_of_det_fderivWithin_eq_zero volume (f' := fun _ ↦ 0) hd
      (fun _ _ ↦ by change LinearMap.det (0 : ℝ →ₗ[ℝ] ℝ) = 0; simp)
  obtain ⟨t, ht, hn⟩ := not_subset.mp
    (show ¬U ⊆ f '' S from fun hs ↦ (Measure.measure_pos_of_mem_nhds volume h).ne'
      (measure_mono_null hs hz))
  exact ⟨t, ht, fun x he hd ↦ hn ⟨x, hd, he⟩⟩

theorem regular_ratio {f b : ℝ → ℝ} {x t y z : ℝ}
    (h : ∀ s : ℝ, (f / b) s = t → ¬HasDerivAt (f / b) 0 s)
    (hf : HasDerivAt f y x) (hb : HasDerivAt b z x) (hn : b x ≠ 0)
    (he : f x = t * b x) : y ≠ t * z := by
  intro hy
  apply h x ((div_eq_iff hn).mpr he)
  have hd := hf.div hb hn
  rw [hy, he, show t * z * b x - t * b x * z = 0 by ring, zero_div] at hd
  exact hd

end TopologyByExample.JonesGraph
