/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Correction
import Mathlib.Tactic.NormNum
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Interchanging sources and sinks in the localization argument

For the inverse map use the inverse of the required isotopy,
conjugated back by the given homeomorphism. Undoing this operation
returns a postcomposition with the required fixed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {X : Type} [MetricSpace X] {x : X} {O : Set X} {G H : Isotopy X} {f : X ≃ₜ X}
  {e : Space → X}

/-- Change a postcomposition of the inverse to a postcomposition of the map. -/
theorem dual (hx : f x = x) (hg : ∀ t, G.map t x = x)
    (h : Correction f.symm (G.inverse.conjugate f.symm) H x (f ⁻¹' O)) :
    Correction f G (H.inverse.conjugate f) x O := by
  have h₀ (t) : (G.inverse.conjugate f.symm).map t x = x := by
    change f.symm ((G.map t).symm (f x)) = x
    rw [hx, (G.map t).symm_apply_eq.mpr (hg t).symm, f.symm_apply_eq.mpr hx.symm]
  refine ⟨?_, ?_, ?_⟩
  · intro t y hy
    have hn : f.symm y ∉ f ⁻¹' O := by rwa [mem_preimage, f.apply_symm_apply]
    change f (H.inverse.map t (f.symm y)) = y
    rw [Isotopy.inverse_mem_supportedIn h.support t _ hn, f.apply_symm_apply]
  · have ht : Tendsto f.symm (𝓝 x) (𝓝 x) := by
      simpa only [f.symm_apply_eq.mpr hx.symm] using f.symm.continuous.tendsto x
    filter_upwards [ht.eventually (h.agrees.inverse h₀)] with y hy
    intro t
    change f (H.inverse.map t (f.symm y)) = G.map t y
    rw [hy t]
    change f (f.symm (G.map t (f (f.symm y)))) = _
    rw [f.apply_symm_apply, f.apply_symm_apply]
  intro z
  change f ((H.map 1).symm (f.symm (f z))) = z ↔ _
  rw [f.symm_apply_apply, eq_comm, ← f.symm_apply_eq, eq_comm, (H.map 1).symm_apply_eq,
    eq_comm, h.fixed, f.symm_apply_eq, eq_comm]

/-- Localize at the doubling source at the origin. -/
theorem at_source (he : IsOpenEmbedding e) (ho : O ∈ 𝓝 (e 0))
    (hx : ∀ t, G.map t (e 0) = e 0) (hl : G.map 1 =ᶠ[𝓝 (e 0)] id)
    (hf : ∀ᶠ z in 𝓝 (0 : Space), f (e z) = e ((2 : ℝ) • z)) :
    ∃ D, Correction f G D (e 0) O := by
  have h₀ : f (e 0) = e 0 := by simpa only [smul_zero] using hf.self_of_nhds
  have ht : Tendsto f (𝓝 (e 0)) (𝓝 (e 0)) := by
    simpa only [h₀] using f.continuous.tendsto (e 0)
  have hi (t) : (G.inverse.conjugate f.symm).map t (e 0) = e 0 := by
    change f.symm ((G.map t).symm (f (e 0))) = e 0
    rw [h₀, (G.map t).symm_apply_eq.mpr (hx t).symm, f.symm_apply_eq.mpr h₀.symm]
  have hl' : (G.inverse.conjugate f.symm).map 1 =ᶠ[𝓝 (e 0)] id := by
    filter_upwards [ht.eventually hl] with y hy
    change f.symm ((G.map 1).symm (f y)) = y
    change G.map 1 (f y) = f y at hy
    rw [(G.map 1).symm_apply_eq.mpr hy.symm, f.symm_apply_apply]
  have hs : Tendsto (fun z : Space ↦ (1 / 2 : ℝ) • z) (𝓝 0) (𝓝 0) := by
    have h : Continuous fun z : Space ↦ (1 / 2 : ℝ) • z := by fun_prop
    simpa only [smul_zero] using h.tendsto 0
  have hf' : ∀ᶠ z in 𝓝 (0 : Space), f.symm (e z) = e (0 + (1 / 2 : ℝ) • (z - 0)) := by
    filter_upwards [hs.eventually hf] with z hz
    rw [sub_zero, zero_add, f.symm_apply_eq, hz, smul_smul]
    norm_num
  obtain ⟨H, h⟩ := at_sink he (ht ho) hi hl' hf'
  exact ⟨_, dual h₀ hx h⟩

assert_standard_axioms at_source

end TopologyByExample.FixedPointIndex.Cancellation.Three
