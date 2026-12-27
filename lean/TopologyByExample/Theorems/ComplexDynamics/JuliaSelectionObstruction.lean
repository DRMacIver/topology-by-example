/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
public import TopologyByExample.Theorems.PlaneTopology.CircleSquareRoots

/-!
# No continuous Julia selection on large parameter circles

For a parameter of modulus larger than two, every bounded orbit
has modulus strictly smaller than the parameter. A continuous
selection would give a square uniformly too close to a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample

variable {c z : ℂ} {R : ℝ}

/-- For parameters beyond the closed disc of radius two, the
escape test is strict at every point of the filled set. -/
theorem norm_lt_parameter_of_mem_filledJuliaSet (hc : 2 < ‖c‖)
    (hz : z ∈ filledJuliaSet c) : ‖z‖ < ‖c‖ := by
  have h : ‖z ^ 2 + c‖ ≤ max 2 ‖c‖ := mem_filledJuliaSet_iff.mp hz 1
  rw [max_eq_right hc.le] at h
  have ht := norm_sub_le (z ^ 2 + c) c
  rw [add_sub_cancel_right, norm_pow] at ht
  by_contra! hn
  nlinarith [sq_le_sq₀ (norm_nonneg c) (norm_nonneg z) |>.mpr hn]

/-- Every continuous choice of a starting point over a circle of
radius greater than two gives an escaping orbit somewhere on it. -/
theorem exists_escape_on_circle {s : ℂ → ℂ} (hr : 2 < R)
    (hs : ContinuousOn s (sphere 0 R)) :
    ∃ c ∈ sphere (0 : ℂ) R, s c ∉ filledJuliaSet c := by
  let p (u : Circle) : ℂ := -(R * (u : ℂ))
  have hp (u : Circle) : ‖p u‖ = R := by
    simp [p, Complex.norm_real, Real.norm_of_nonneg (show 0 ≤ R by linarith)]
  have hm (u : Circle) : p u ∈ sphere (0 : ℂ) R := by
    rw [mem_sphere, dist_zero_right, hp]
  have hg : Continuous (s ∘ p) :=
    hs.comp_continuous (continuous_const.mul continuous_subtypeVal).neg hm
  obtain ⟨u, hu⟩ := exists_norm_sq_sub_ge_circle hg R
  refine ⟨p u, hm u, fun hz ↦ hu.not_gt ?_⟩
  have h := norm_lt_parameter_of_mem_filledJuliaSet (show 2 < ‖p u‖ by rwa [hp])
    (quadraticMap_mem_filledJuliaSet_iff.mpr hz)
  rw [hp] at h
  exact h

/-- The parameter projection has no continuous section on any set
containing a circle about zero of radius greater than two. -/
theorem not_exists_section_of_large_circle {A : Set ℂ} (hr : 2 < R)
    (ha : sphere (0 : ℂ) R ⊆ A) {G : Set (ℂ × ℂ)} (hg : G ⊆ quadraticFilledJuliaGraph) :
    ¬∃ s : C(↥A, ↥G), ∀ a, (s a).val.1 = a.val := by
  classical
  rintro ⟨s, he⟩
  let f (b : ℂ) := if h : b ∈ A then (s ⟨b, h⟩).val.2 else 0
  have hf : ContinuousOn f A := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact (continuous_subtypeVal.comp s.continuous).snd.congr
      fun b ↦ by simp [domRestrict, f, b.property]
  obtain ⟨c, hc, hn⟩ := exists_escape_on_circle hr (hf.mono ha)
  let a : A := ⟨c, ha hc⟩
  have hz : (s a).val.2 ∈ filledJuliaSet (s a).val.1 := hg (s a).property
  rw [he] at hz
  apply hn
  unfold f
  rw [dite_eq_left (ha hc)]
  exact hz

/-- Even the full space of bounded pairs has no global section
over the parameter plane. -/
theorem not_exists_global_filledJulia_selection :
    ¬∃ s : ℂ → ℂ, Continuous s ∧ ∀ c, s c ∈ filledJuliaSet c := by
  rintro ⟨s, hs, he⟩
  obtain ⟨c, _, h⟩ := exists_escape_on_circle (show (2 : ℝ) < 3 by norm_num) hs.continuousOn
  exact h (he c)

end TopologyByExample
