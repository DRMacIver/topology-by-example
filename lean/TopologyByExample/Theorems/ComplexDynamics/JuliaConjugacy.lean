/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticContinuity
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
public import TopologyByExample.Theorems.OrbitConjugacy
public import TopologyByExample.Theorems.TopologicalConjugacy
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Stability of the dynamics on expanding quadratic Julia sets

Use the continuous divided difference to extend a derivative
estimate on the Julia set to a uniform expansion estimate for
nearby parameters and pairs of points. Orbit matching then gives
conjugacies uniformly close to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Filter Set Topology

namespace TopologyByExample

variable {c : ℂ}

/-- Forward invariance of the Julia set. -/
theorem mapsTo_quadraticMap_juliaSet (c : ℂ) :
    MapsTo (quadraticMap c) (juliaSet c) (juliaSet c) :=
  fun _ ↦ quadraticMap_mem_juliaSet_iff.mpr

/-- Dynamics restricted to the Julia set. -/
noncomputable def juliaMap (c : ℂ) : juliaSet c → juliaSet c :=
  (mapsTo_quadraticMap_juliaSet c).restrict _ _ _

/-- A derivative bound on the Julia set gives uniform metric
expansion near the diagonal, including for nearby maps. -/
theorem IsExpandingQuadratic.exists_expandsNearFibre (hc : IsExpandingQuadratic c) :
    ∃ p : ℕ, 0 < p ∧ ∃ q : ℝ, 1 < q ∧
      ExpandsNearFibre quadraticMap (juliaSet c) c p q := by
  obtain ⟨p, hp, h⟩ := hc
  have hd : Continuous (fun z ↦ deriv ((quadraticMap c)^[p]) z) :=
    continuous_deriv_iterate_quadraticMap continuous_const continuous_id p
  obtain ⟨r, hr, he⟩ := (isCompact_juliaSet c).exists_forall_le' hd.norm.continuousOn h
  obtain ⟨q, hq, hqr⟩ := exists_between hr
  refine ⟨p, hp, q, hq, ?_⟩
  intro x hx
  have hl : q < ‖quadraticSlope c x x p‖ := by
    rw [← (hasDerivAt_quadraticSlope c x p).deriv]
    exact hqr.trans_le (he _ hx)
  have hs : Continuous (fun z : ℂ × ℂ × ℂ ↦ ‖quadraticSlope z.1 z.2.2 z.2.1 p‖) :=
    (continuous_quadraticSlope p).norm.comp
      (continuous_fst.prodMk (continuous_snd.snd.prodMk continuous_snd.fst))
  filter_upwards [(hs.tendsto (c, x, x)) (le_mem_nhds hl)] with z hz
  rw [dist_eq_norm, dist_eq_norm, sub_iterate_quadraticMap, norm_mul]
  exact mul_le_mul_of_nonneg_right hz (norm_nonneg _)

/-- Near an expanding parameter where the Julia sets are continuous
there is a uniform matching radius for all the dynamics. -/
theorem IsExpandingQuadratic.exists_eventually_matching (hc : IsExpandingQuadratic c)
    (hk : ContinuousAt quadraticJuliaCompact c) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ ∈ Ioo 0 ε, ∀ᶠ b in 𝓝 c,
      UniqueOrbitMatching (quadraticMap c) (quadraticMap b) (juliaSet c) (juliaSet b) δ := by
  obtain ⟨p, hp, q, hq, he⟩ := hc.exists_expandsNearFibre
  exact he.exists_eventually_uniqueOrbitMatching (K := quadraticJuliaCompact) hp hq
    continuous_uncurry_quadraticMap isOpenMap_quadraticMap (fun _ _ ↦ Metric.isPreconnected_ball)
    hk (fun _ ↦ Set.ext fun _ ↦ quadraticMap_mem_juliaSet_iff) hε

/-- Nearby Julia dynamics are conjugate by maps which move every
point and every subsequent iterate by less than the prescribed error. -/
theorem IsExpandingQuadratic.eventually_exists_conjugacy (hc : IsExpandingQuadratic c)
    (hk : ContinuousAt quadraticJuliaCompact c) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ b in 𝓝 c, ∃ e : juliaSet c ≃ₜ juliaSet b, Semiconj e (juliaMap c) (juliaMap b) ∧
      ∀ x, ∀ n : ℕ, dist ((quadraticMap c)^[n] x.val) ((quadraticMap b)^[n] (e x).val) < ε := by
  obtain ⟨δ, hd, he⟩ := hc.exists_eventually_matching hk hε
  filter_upwards [he] with b hb
  obtain ⟨e, ht, hm⟩ := hb.exists_conjugacy (isCompact_juliaSet c) (isCompact_juliaSet b)
    (continuous_quadraticMap c) (continuous_quadraticMap b)
    (mapsTo_quadraticMap_juliaSet c) (mapsTo_quadraticMap_juliaSet b)
  exact ⟨e, ht, fun x n ↦ (hm x n).trans_lt hd.2⟩

end TopologyByExample
