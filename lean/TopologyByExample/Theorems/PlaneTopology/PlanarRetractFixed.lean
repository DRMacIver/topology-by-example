/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.UnitInterval

/-!
# Brouwer's theorem for compact retracts of real normed spaces

A compact retract of a finite-dimensional real normed space is a retract
of a finite cube. In coordinates, take a large closed box containing the
image of the section and rescale each interval. Brouwer's theorem on the
cube then gives a fixed point for every continuous self-map of the retract.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Metric Set

namespace TopologyByExample

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E]

/-- A retraction with bounded section into a finite-dimensional real normed
space factors through a cube of the same dimension as that space. -/
theorem exists_retraction_fin_unitInterval_of_bounded_section
    (i : C(X, E)) (r : C(E, X)) (hri : ∀ x, r (i x) = x)
    (hb : IsBounded (range i)) :
    ∃ j : C(X, Fin (Module.finrank ℝ E) → unitInterval),
      ∃ p : C(Fin (Module.finrank ℝ E) → unitInterval, X), ∀ x, p (j x) = x := by
  let e := (Module.finBasis ℝ E).equivFunL
  have hb' : IsBounded (e '' range i) := e.toContinuousLinearMap.lipschitzWith.isBounded_image hb
  obtain ⟨R, hR, hr⟩ := hb'.subset_ball_lt 0 0
  have hbox (x : X) (k : Fin (Module.finrank ℝ E)) : e (i x) k ∈ Icc (-R) R := by
    have hn : ‖e (i x)‖ < R := mem_ball_zero_iff.mp (hr (mem_image_of_mem e (mem_range_self x)))
    apply abs_le.mp
    rw [← Real.norm_eq_abs]
    exact (norm_le_pi_norm _ k).trans hn.le
  let a : Icc (-R) R ≃ₜ unitInterval := iccHomeoI _ _ (neg_lt_self hR)
  let j : C(X, Fin (Module.finrank ℝ E) → unitInterval) :=
    ⟨fun x k ↦ a ⟨_, hbox x k⟩, continuous_pi fun k ↦
      a.continuous.comp (((continuous_apply k).comp
        (e.continuous.comp i.continuous)).subtype_mk _)⟩
  let p : C(Fin (Module.finrank ℝ E) → unitInterval, X) :=
    ⟨fun u ↦ r (e.symm (fun k ↦ (a.symm (u k) : ℝ))),
      r.continuous.comp (e.symm.continuous.comp (continuous_pi fun k ↦
        continuous_subtypeVal.comp (a.symm.continuous.comp (continuous_apply k))))⟩
  refine ⟨j, p, fun x ↦ ?_⟩
  have he : (fun k ↦ (a.symm (j x k) : ℝ)) = e (i x) := by
    funext k
    exact congrArg Subtype.val (a.symm_apply_apply ⟨_, hbox x k⟩)
  change r (e.symm (fun k ↦ (a.symm (j x k) : ℝ))) = x
  rw [he, e.symm_apply_apply, hri]

/-- A space with a bounded section of a retraction from a finite-dimensional
real normed space has the fixed-point property. -/
theorem fixedPointProperty_of_bounded_section
    (i : C(X, E)) (r : C(E, X)) (hri : ∀ x, r (i x) = x)
    (hb : IsBounded (range i)) : FixedPointProperty X := by
  obtain ⟨j, p, hp⟩ := exists_retraction_fin_unitInterval_of_bounded_section i r hri hb
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨u, hu⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval _).out
    (fun u ↦ j (f (p u))) (j.continuous.comp (hf.comp p.continuous))
  exact ⟨p u, (hp _).symm.trans (congrArg p hu)⟩

/-- Every compact retract of a finite-dimensional real normed space has
the fixed-point property. -/
theorem fixedPointProperty_of_compact_retract [CompactSpace X]
    (i : C(X, E)) (r : C(E, X)) (hri : ∀ x, r (i x) = x) : FixedPointProperty X :=
  fixedPointProperty_of_bounded_section i r hri (isCompact_range i.continuous).isBounded

end TopologyByExample
