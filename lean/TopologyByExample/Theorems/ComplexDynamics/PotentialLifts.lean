/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TauCetiPlane.Analysis.Complex.Conformal.Montel.Basic
public import Mathlib.Analysis.Complex.OpenMapping
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.UniformSpace.LocallyUniformConvergence
import Mathlib.Tactic.Linarith

/-!
# Uniform shrinking of holomorphic lifts

Consider a continuous potential with compact sublevel sets. A family
of holomorphic maps on a connected domain has small oscillation on
compacta if their potentials are a common function multiplied by
factors tending to zero, provided that the common function is positive
somewhere. The argument is an application of Montel's theorem and the
open mapping theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TauCeti Metric Bornology

namespace TopologyByExample

variable {U K : Set ℂ} {P q : ℂ → ℝ}

/-- A locally uniform limit at potential zero which is approached from
positive potential at one point must be constant. -/
theorem constant_of_tendsto_potential {g : ℂ → ℂ} {F : ℕ → ℂ → ℂ}
    (ho : IsOpen U) (hu : IsPreconnected U) (hp : Continuous P)
    (hg : DifferentiableOn ℂ g U) (ht : ∀ z ∈ U, Tendsto (fun n ↦ F n z) atTop (𝓝 (g z)))
    (hz : ∀ z ∈ U, Tendsto (fun n ↦ P (F n z)) atTop (𝓝 0))
    (ha : ∃ z ∈ U, ∀ n, 0 < P (F n z)) :
    ∃ w, ∀ z ∈ U, g z = w := by
  refine ((hg.analyticOnNhd ho).is_constant_or_isOpen hu).resolve_right fun h ↦ ?_
  obtain ⟨a, ha, hpos⟩ := ha
  obtain ⟨n, b, hb, he⟩ := ((ht a ha).eventually
    ((h _ Subset.rfl ho).eventually_mem (mem_image_of_mem g ha))).exists
  have h0 : P (g b) = 0 := tendsto_nhds_unique ((hp.tendsto _).comp (ht b hb)) (hz b hb)
  exact (hpos n).ne (h0.symm.trans (congrArg P he))

/-- Uniform oscillation bound for *all* holomorphic lifts with prescribed
potential. No choice of compatible sheets is required. -/
theorem eventually_small_lifts_of_potential
    (ho : IsOpen U) (hu : IsPreconnected U) (hp : Continuous P)
    (hb : ∀ r : ℝ, IsCompact {z | P z ≤ r}) (hq : ContinuousOn q U)
    (ha : ∃ z ∈ U, 0 < q z) {d : ℝ} (hd : 1 < d)
    (hk : IsCompact K) (hku : K ⊆ U) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ g : ℂ → ℂ, DifferentiableOn ℂ g U →
      (∀ z ∈ U, q z = d ^ n * P (g z)) → ∀ x ∈ K, ∀ y ∈ K, dist (g x) (g y) < ε := by
  rw [eventually_atTop]
  by_contra! h
  choose m hm F hf he x hx y hy hbad using h
  have hd' := zero_lt_one.trans hd
  have hdiv (n : ℕ) (z) (hz : z ∈ U) : P (F n z) = q z / d ^ m n :=
    (eq_div_iff (pow_pos hd' _).ne').mpr ((mul_comm _ _).trans (he n z hz).symm)
  have hbd : IsLocallyBoundedOn F U := by
    rw [isLocallyBoundedOn_def]
    intro L hl hL
    obtain ⟨r, hr⟩ := isBounded_iff_forall_norm_le.mp (hL.image_of_continuousOn
      (hq.mono hl)).isBounded
    obtain ⟨R, hR⟩ := isBounded_iff_forall_norm_le.mp (hb |r|).isBounded
    refine ⟨R, fun n z hz ↦ hR _ ?_⟩
    change P (F n z) ≤ |r|
    rw [hdiv n z (hl hz), div_le_iff₀ (pow_pos hd' _)]
    exact (le_abs_self _).trans ((hr _ (mem_image_of_mem q hz)).trans ((le_abs_self _).trans
      (le_mul_of_one_le_right (abs_nonneg _) (one_le_pow₀ hd.le))))
  obtain ⟨φ, g, hφ, hg, ht⟩ := montel ho hf hbd
  have hm' : Tendsto (fun n ↦ m (φ n)) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ hm (φ n)) hφ.tendsto_atTop
  have hz (z) (h : z ∈ U) : Tendsto (fun n ↦ P (F (φ n) z)) atTop (𝓝 0) := by
    simp_rw [fun n ↦ hdiv (φ n) z h]
    exact tendsto_const_nhds.div_atTop ((tendsto_pow_atTop_atTop_of_one_lt hd).comp hm')
  obtain ⟨a, ha, hpos⟩ := ha
  have he' : ∀ n, 0 < P (F (φ n) a) := fun n ↦ by
    rw [hdiv _ _ ha]
    exact div_pos hpos (pow_pos hd' _)
  obtain ⟨w, hw⟩ := constant_of_tendsto_potential (F := fun n ↦ F (φ n))
    ho hu hp hg (fun _ h ↦ ht.tendsto_at h) hz ⟨a, ha, he'⟩
  have ht' := (tendstoLocallyUniformlyOn_iff_forall_isCompact ho).mp ht K hku hk
  obtain ⟨n, hn⟩ := (Metric.tendstoUniformlyOn_iff.mp ht' _ (half_pos hε)).exists
  have h₁ := hn _ (hx (φ n))
  have h₂ := hn _ (hy (φ n))
  rw [hw _ (hku (hx _)), dist_comm] at h₁
  rw [hw _ (hku (hy _))] at h₂
  apply (hbad (φ n)).not_gt
  exact (dist_triangle _ w _).trans_lt (by linarith)

end TopologyByExample
