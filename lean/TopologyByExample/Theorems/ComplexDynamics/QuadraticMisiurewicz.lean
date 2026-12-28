/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Theorems.ComplexDynamics.QuadraticLifts
import TopologyByExample.Theorems.ConvexCorridors
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPotential
import Mathlib.Data.Set.Finite.Lattice

/-!
# Strictly preperiodic critical orbits

For a strictly preperiodic critical point, an affine translate of
squaring parametrises a neighbourhood of any given target. The
parametrisation can be extended to a convex domain large enough
to reach the basin of infinity without meeting the postcritical
set away from the centre of the parametrisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

/-- The strict forward orbit of the critical point, starting at the
critical value. -/
def quadraticPostcriticalSet (c : ℂ) : Set ℂ :=
  range fun n : ℕ ↦ (quadraticMap c)^[n] c

/-- The Misiurewicz parameters. The critical point is preperiodic but
never returns to itself. -/
def quadraticMisiurewiczSet : Set ℂ :=
  {c | (quadraticPostcriticalSet c).Finite ∧ 0 ∉ quadraticPostcriticalSet c}

variable {c : ℂ}

/-- A finite critical orbit implies boundedness. -/
theorem mem_mandelbrotSet_of_finite_postcriticalSet (hc : (quadraticPostcriticalSet c).Finite) :
    c ∈ mandelbrotSet :=
  mem_mandelbrotSet_iff_self.mpr hc.isBounded

/-- All Misiurewicz parameters have connected filled Julia sets. -/
theorem quadraticMisiurewiczSet_subset_mandelbrotSet : quadraticMisiurewiczSet ⊆ mandelbrotSet :=
  fun _ hc ↦ mem_mandelbrotSet_of_finite_postcriticalSet hc.1

/-- No point of the critical orbit after time zero is critical. -/
theorem iterate_ne_zero_of_misiurewicz (hc : c ∈ quadraticMisiurewiczSet) (n : ℕ) :
    (quadraticMap c)^[n] c ≠ 0 :=
  fun he ↦ hc.2 ⟨n, he⟩

/-- The inverse image of a finite set under a quadratic is finite. -/
theorem finite_preimage_quadraticMap (c : ℂ) {S : Set ℂ} (hs : S.Finite) :
    (quadraticMap c ⁻¹' S).Finite := by
  have hf (x : ℂ) : (quadraticMap c ⁻¹' {x}).Finite := by
    obtain ⟨w, rfl⟩ := surjective_quadraticMap c x
    apply (finite_singleton (-w)).insert w |>.subset
    intro y hy
    have h : y ^ 2 = w ^ 2 := add_right_cancel (show y ^ 2 + c = w ^ 2 + c from hy)
    exact sq_eq_sq_iff_eq_or_eq_neg.mp h
  refine (hs.biUnion (t := fun x ↦ quadraticMap c ⁻¹' {x}) fun x _ ↦ hf x).subset ?_
  exact fun _ hz ↦ mem_iUnion₂.mpr ⟨_, hz, rfl⟩

/-- A convex lifting domain for any target point. It reaches a point of
positive potential and avoids all undesired branch values. -/
theorem exists_quadratic_lifting_domain (hc : (quadraticPostcriticalSet c).Finite) (a : ℂ) :
    ∃ U : Set ℂ, IsOpen U ∧ Convex ℝ U ∧ 0 ∈ U ∧
      (∃ z ∈ U, 0 < quadraticPotential c (quadraticMap a z)) ∧
      ∀ z ∈ U, ∀ n : ℕ, quadraticMap a z = (quadraticMap c)^[n] c → z = 0 := by
  let S := (quadraticMap a ⁻¹' quadraticPostcriticalSet c) \ {0}
  have hs : S.Finite := (finite_preimage_quadraticMap a hc).sdiff
  have h0 : 0 ∉ S := fun h ↦ h.2 rfl
  let R := max (max 2 ‖c‖) ‖a‖
  obtain ⟨U, ho, hu, hm, hz, z, hzu, hR⟩ := exists_convex_open_avoiding_finite hs h0 R
  refine ⟨U, ho, hu, hz, ⟨z, hzu, ?_⟩, fun w hw n hn ↦ ?_⟩
  · by_contra! h
    have hb := filledJuliaSet_subset c (mem_filledJuliaSet_iff_potential_nonpos.mpr h)
    have hh : z ∈ quadraticMap a ⁻¹' closedBall 0 R :=
      closedBall_subset_closedBall (le_max_left _ _) hb
    have hl : max 2 ‖a‖ ≤ R :=
      max_le (le_max_of_le_left (le_max_left _ _)) (le_max_right _ _)
    have he := preimage_quadraticMap_closedBall_subset hl hh
    rw [mem_closedBall, dist_zero_right] at he
    exact hR.not_ge he
  · by_contra h
    exact hm hw ⟨⟨n, hn.symm⟩, h⟩

end TopologyByExample
