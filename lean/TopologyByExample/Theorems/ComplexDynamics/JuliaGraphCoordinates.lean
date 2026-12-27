/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticRightFixedPoint
public import TopologyByExample.Theorems.ExteriorSections
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples
import TopologyByExample.Theorems.ComplexDynamics.RealJuliaFixedPoints
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The dynamical coordinate of the quadratic graphs

Every point of the dynamical plane occurs in the Julia graph.
Two steps suffice to place it on a repelling fixed point for a
suitable choice of parameter. Outside the half-unit disc one can
even use a fixed point itself, giving a continuous section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Metric Topology

namespace TopologyByExample

/-- A prescribed fixed point of norm larger than one half belongs
to its Julia set. -/
theorem mem_juliaSet_fixedPointParameter {z : ℂ} (hz : 1 / 2 < ‖z‖) :
    z ∈ juliaSet (fixedPointParameter z) := by
  have hf : IsFixedPt (quadraticMap (fixedPointParameter z)) z :=
    fixedPointParameter_eq_iff.mp rfl
  apply mem_juliaSet_of_repelling_periodic one_pos (hf.isPeriodicPt 1)
  rw [iterate_one, norm_deriv_quadraticMap]
  linarith

/-- Any marked point can be made to land on a repelling fixed
point in two steps. The fixed point has real part at least one. -/
theorem exists_parameter_landing_on_fixed (z : ℂ) :
    ∃ c w : ℂ, 1 ≤ w.re ∧ quadraticMap c w = w ∧ quadraticMap c z = -w ∧
      (quadraticMap c)^[2] z = w ∧ z ∈ juliaSet c := by
  obtain ⟨v, hv⟩ := IsAlgClosed.exists_pow_nat_eq (1 + z ^ 2) (n := 2) two_pos
  obtain ⟨u, hu, hu'⟩ : ∃ u : ℂ, u ^ 2 = 1 + z ^ 2 ∧ 0 ≤ u.re := by
    rcases le_total 0 v.re with h | h
    · exact ⟨v, hv, h⟩
    · exact ⟨-v, (neg_sq _).trans hv, by simpa using h⟩
  let w := 1 + u
  let c := fixedPointParameter w
  have hw : 1 ≤ w.re := by simp [w, hu']
  have hf : quadraticMap c w = w := fixedPointParameter_eq_iff.mp rfl
  have he : quadraticMap c z = -w := by
    change z ^ 2 + (1 + u - (1 + u) ^ 2) = -(1 + u)
    linear_combination -hu
  have ht : (quadraticMap c)^[2] z = w := by
    change quadraticMap c (quadraticMap c z) = w
    rw [he, show quadraticMap c (-w) = quadraticMap c w from congrArg (· + c) (neg_sq _), hf]
  refine ⟨c, w, hw, hf, he, ht, ?_⟩
  change quadraticMap c (quadraticMap c z) = w at ht
  rw [← quadraticMap_mem_juliaSet_iff, ← quadraticMap_mem_juliaSet_iff, ht]
  exact mem_juliaSet_fixedPointParameter (by linarith [Complex.re_le_norm w])

/-- Every dynamical coordinate belongs to some Julia set. -/
theorem surjective_snd_quadraticJuliaGraph :
    Surjective (fun p : quadraticJuliaGraph ↦ p.val.2) := by
  intro z
  obtain ⟨c, _, _, _, _, _, hj⟩ := exists_parameter_landing_on_fixed z
  exact ⟨⟨(c, z), hj⟩, rfl⟩

/-- The graph of filled Julia sets has a global section through
the fixed points for projection onto the dynamical plane. -/
theorem exists_quadraticFilledJuliaGraph_section_snd :
    ∃ s : C(ℂ, ↥quadraticFilledJuliaGraph), ∀ z, (s z).val = (fixedPointParameter z, z) := by
  have hm (z : ℂ) : (fixedPointParameter z, z) ∈ quadraticFilledJuliaGraph := by
    have hf : IsFixedPt (quadraticMap (fixedPointParameter z)) z :=
      fixedPointParameter_eq_iff.mp rfl
    change z ∈ filledJuliaSet (fixedPointParameter z)
    exact Bornology.isBounded_singleton.subset
      (show range (fun n : ℕ ↦ (quadraticMap (fixedPointParameter z))^[n] z) ⊆ {z} from
        range_subset_iff.mpr fun n ↦ (hf.iterate n).eq)
  exact ⟨⟨fun z ↦ ⟨_, hm z⟩,
    (continuous_fixedPointParameter.prodMk continuous_id).subtype_mk _⟩, fun _ ↦ rfl⟩

/-- Over the exterior of the closed half-unit disc the fixed-point
section takes values in the Julia graph itself. -/
theorem hasExteriorSection_of_quadraticJuliaGraph_subset {G : Set (ℂ × ℂ)}
    (hg : quadraticJuliaGraph ⊆ G) :
    HasExteriorSection (fun p : G ↦ p.val.2) :=
  ⟨continuous_subtypeVal.snd, 1 / 2, ⟨fun z ↦ ⟨(fixedPointParameter z.val, z.val),
    hg (mem_juliaSet_fixedPointParameter z.property)⟩,
      ((continuous_fixedPointParameter.comp continuous_subtypeVal).prodMk
        continuous_subtypeVal).subtype_mk _⟩, fun _ ↦ rfl⟩

/-- For escaping pairs the parameter zero supplies an exterior section. -/
theorem hasExteriorSection_compl_quadraticFilledJuliaGraph :
    HasExteriorSection (fun p : ↥(quadraticFilledJuliaGraphᶜ) ↦ p.val.2) := by
  have hm (z : ℂ) (hz : 1 < ‖z‖) : ((0 : ℂ), z) ∈ quadraticFilledJuliaGraphᶜ := by
    change z ∉ filledJuliaSet 0
    simpa [filledJuliaSet_zero, mem_closedBall] using hz
  exact ⟨continuous_subtypeVal.snd, 1, ⟨fun z ↦ ⟨_, hm z.val z.property⟩,
    (continuous_const.prodMk continuous_subtypeVal).subtype_mk _⟩, fun _ ↦ rfl⟩

end TopologyByExample
