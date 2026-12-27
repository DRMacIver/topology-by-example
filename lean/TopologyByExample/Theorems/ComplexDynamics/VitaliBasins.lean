/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.PeriodicStability
public import TopologyByExample.Theorems.BoundedOrbits
public import Mathlib.Analysis.Calculus.Deriv.Basic
import TopologyByExample.Theorems.AttractingBasins
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# Attracting basins on domains of bounded orbits

A locally bounded family of holomorphic functions which converges
to a constant on a neighbourhood converges to the same constant
throughout the domain. Applied to iterates, this separates distinct
periodic points on an attracting cycle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology Bornology TauCeti

namespace TopologyByExample

variable {U : Set ℂ} {a x : ℂ}

/-- Propagation of convergence to a constant by Vitali and analytic
uniqueness, for vector-valued holomorphic functions. -/
theorem tendstoLocallyUniformlyOn_const_of_vitali
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [ProperSpace E]
    {F : ℕ → ℂ → E} {b : E} (ho : IsOpen U) (hu : IsPreconnected U) (ha : a ∈ U)
    (hd : ∀ n, DifferentiableOn ℂ (F n) U) (hb : IsLocallyBoundedOn F U)
    (h : ∀ᶠ z in 𝓝 a, Tendsto (fun n ↦ F n z) atTop (𝓝 b)) :
    TendstoLocallyUniformlyOn F (fun _ ↦ b) atTop U := by
  obtain ⟨g, hg, ht⟩ := vitali_of_eventually_tendsto ho hu ha hd hb
    (h.mono fun _ hz ↦ ⟨b, hz⟩)
  have he : g =ᶠ[𝓝 a] fun _ ↦ b := by
    filter_upwards [ho.mem_nhds ha, h] with z hz hz'
    exact tendsto_nhds_unique (ht.tendsto_at hz) hz'
  exact ht.congr_right ((hg.analyticOnNhd ho).eqOn_of_preconnected_of_eventuallyEq
    analyticOnNhd_const hu ha he)

variable {f : ℂ → ℂ} {p : ℕ}

/-- The entire interior component of an attracting periodic point
converges under the return iteration. -/
theorem tendsto_return_on_interior_component (hf : Differentiable ℂ f)
    (hb : IsBounded (boundedOrbitSet f)) (ha : IsPeriodicPt f p a)
    (hd : ‖deriv (f^[p]) a‖ < 1)
    (hx : x ∈ connectedComponentIn (interior (boundedOrbitSet f)) a) :
    Tendsto (fun n : ℕ ↦ (f^[p])^[n] x) atTop (𝓝 a) := by
  let V := connectedComponentIn (interior (boundedOrbitSet f)) a
  have hv : a ∈ V := mem_connectedComponentIn (connectedComponentIn_nonempty_iff.mp ⟨x, hx⟩)
  obtain ⟨R, hr⟩ := isBounded_iff_forall_norm_le.mp hb
  have hl : IsLocallyBoundedOn (fun n : ℕ ↦ (f^[p])^[n]) V := by
    apply isLocallyBoundedOn_of_forall_norm_le (C := R)
    intro n z hz
    rw [← iterate_mul]
    exact hr _ ((iterate_mem_boundedOrbitSet_iff _).mpr
      (interior_subset (connectedComponentIn_subset _ _ hz)))
  have h := eventually_tendsto_iterate_of_attracting ((hf.iterate p) a).hasDerivAt ha hd
  exact (tendstoLocallyUniformlyOn_const_of_vitali isOpen_interior.connectedComponentIn
    isPreconnected_connectedComponentIn hv (fun n ↦ ((hf.iterate p).iterate n).differentiableOn)
    hl h).tendsto_at hx

/-- Distinct points of an attracting cycle must be in distinct
interior components of the bounded-orbit locus. -/
theorem eq_of_attracting_of_same_interior_component (hf : Differentiable ℂ f)
    (hb : IsBounded (boundedOrbitSet f)) (ha : IsPeriodicPt f p a)
    (hd : ‖deriv (f^[p]) a‖ < 1) (hx : IsPeriodicPt f p x)
    (hm : x ∈ connectedComponentIn (interior (boundedOrbitSet f)) a) : x = a :=
  tendsto_nhds_unique (tendsto_const_nhds.congr (fun n ↦ (iterate_fixed hx n).symm))
    (tendsto_return_on_interior_component hf hb ha hd hm)

end TopologyByExample
