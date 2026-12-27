/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TauCetiPlane.Analysis.Normed.Group.LocallyBounded
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.FDeriv.Basic
public import Mathlib.Topology.UniformSpace.LocallyUniformConvergence
public import Mathlib.Dynamics.PeriodicPts.Defs
import TauCetiPlane.Analysis.Complex.Conformal.Vitali

/-!
# Periodic points and holomorphic families

If a subsequence of iterates at a marked point converges throughout a
neighbourhood, Vitali's theorem extends convergence over every connected
open region of local boundedness. This constrains the possible periods
of the marked point at other parameters in the same region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function TauCeti

namespace TopologyByExample

/-- A periodic point with convergent iterates must be a fixed point.
Only uniqueness of limits is used. -/
theorem isFixedPt_of_periodic_of_tendsto {X : Type*} [TopologicalSpace X] [T2Space X]
    {f : X → X} {x y : X} {p : ℕ} (hp : 0 < p) (hx : IsPeriodicPt f p x)
    (ht : Tendsto (fun n : ℕ ↦ f^[n] x) atTop (𝓝 y)) : IsFixedPt f x := by
  have h : Tendsto (fun n ↦ p * n) atTop atTop :=
    tendsto_atTop_mono (fun i ↦ Nat.le_mul_of_pos_left i hp) tendsto_id
  have hm (n : ℕ) : f^[p * n] x = x := hx.mul_const n
  have h₀ : Tendsto (fun _ : ℕ ↦ x) atTop (𝓝 y) := by
    simpa only [comp_def, hm] using ht.comp h
  have h₁ : Tendsto (fun _ : ℕ ↦ f x) atTop (𝓝 y) := by
    simpa only [comp_def, iterate_succ_apply', hm] using
      (ht.comp (tendsto_add_atTop_nat 1)).comp h
  exact (tendsto_nhds_unique tendsto_const_nhds h₁).trans
    (tendsto_nhds_unique h₀ tendsto_const_nhds)

variable {U : Set ℂ} {a b : ℂ}
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [ProperSpace E]

/-- Convergence near one point of a locally bounded sequence of holomorphic
maps on a domain gives a holomorphic limit on the whole domain. -/
theorem vitali_of_eventually_tendsto {F : ℕ → ℂ → E}
    (ho : IsOpen U) (hu : IsPreconnected U) (ha : a ∈ U)
    (hd : ∀ n, DifferentiableOn ℂ (F n) U) (hb : IsLocallyBoundedOn F U)
    (h : ∀ᶠ z in 𝓝 a, ∃ w, Tendsto (fun n ↦ F n z) atTop (𝓝 w)) :
    ∃ g : ℂ → E, DifferentiableOn ℂ g U ∧ TendstoLocallyUniformlyOn F g atTop U := by
  let V := U ∩ {z | ∃ w, Tendsto (fun n ↦ F n z) atTop (𝓝 w)}
  have hv : V ∈ 𝓝 a := inter_mem (ho.mem_nhds ha) h
  have hv' : AccPt a (𝓟 V) :=
    accPt_iff_frequently_nhdsNE.mpr (Eventually.frequently (mem_nhdsWithin_of_mem_nhds hv))
  exact vitali ho hu hd hb inter_subset_left ha hv' (fun _ hz ↦ hz.2)

/-- From convergence near one parameter, Vitali propagates convergence
of the marked orbits sampled every `p` steps to a holomorphic limit. -/
theorem vitali_of_eventually_tendsto_iterate {f : ℂ → E → E} {x : ℂ → E}
    {p : ℕ} (ho : IsOpen U) (hu : IsPreconnected U) (ha : a ∈ U)
    (hd : ∀ n : ℕ, DifferentiableOn ℂ (fun z ↦ (f z)^[n] (x z)) U)
    (hl : IsLocallyBoundedOn (fun n z ↦ (f z)^[n] (x z)) U)
    (h : ∀ᶠ z in 𝓝 a, ∃ w, Tendsto (fun n : ℕ ↦ ((f z)^[p])^[n] (x z)) atTop (𝓝 w)) :
    ∃ g : ℂ → E, DifferentiableOn ℂ g U ∧
      TendstoLocallyUniformlyOn (fun n z ↦ ((f z)^[p])^[n] (x z)) g atTop U := by
  let F := fun (n : ℕ) (z : ℂ) ↦ ((f z)^[p])^[n] (x z)
  have hd' (n : ℕ) : DifferentiableOn ℂ (F n) U := by
    simpa only [F, iterate_mul] using hd (p * n)
  have hl' : IsLocallyBoundedOn F U := by
    simpa only [F, iterate_mul] using hl.comp (fun n : ℕ ↦ p * n)
  exact vitali_of_eventually_tendsto ho hu ha hd' hl' h

/-- In a holomorphic family with locally bounded marked orbit, convergence
along multiples of a fixed step in a neighbourhood forces that step to be
a return time at every periodic parameter in the same domain. -/
theorem isPeriodicPt_of_vitali {f : ℂ → E → E} {x : ℂ → E}
    {p q : ℕ} (ho : IsOpen U) (hu : IsPreconnected U) (ha : a ∈ U) (hb : b ∈ U)
    (hd : ∀ n : ℕ, DifferentiableOn ℂ (fun z ↦ (f z)^[n] (x z)) U)
    (hl : IsLocallyBoundedOn (fun n z ↦ (f z)^[n] (x z)) U)
    (h : ∀ᶠ z in 𝓝 a, ∃ w, Tendsto (fun n : ℕ ↦ ((f z)^[p])^[n] (x z)) atTop (𝓝 w))
    (hq : 0 < q) (hy : IsPeriodicPt (f b) q (x b)) : IsPeriodicPt (f b) p (x b) := by
  obtain ⟨g, _, hg⟩ := vitali_of_eventually_tendsto_iterate ho hu ha hd hl h
  exact isFixedPt_of_periodic_of_tendsto hq (hy.iterate p) (hg.tendsto_at hb)

end TopologyByExample
