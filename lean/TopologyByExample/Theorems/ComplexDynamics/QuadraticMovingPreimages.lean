/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticTraps
import TopologyByExample.Theorems.ComplexDynamics.QuadraticLifts
import TauCetiPlane.Analysis.Convex.SimplyConnected

/-!
# Moving preimages of holomorphic targets in a quadratic family

For holomorphically varying parameter and target, a chosen finite
backward orbit avoiding the critical point continues holomorphically.
The domain is allowed to shrink at each step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology Metric TauCeti

namespace TopologyByExample

variable {p g : ℂ → ℂ} {a z : ℂ} {U : Set ℂ}

/-- A single noncritical preimage of a holomorphic target persists
near the parameter, with the chosen value on the central fibre. -/
theorem exists_moving_quadratic_preimage (hu : U ∈ 𝓝 a)
    (hp : DifferentiableOn ℂ p U) (hg : DifferentiableOn ℂ g U)
    (hz : z ≠ 0) (he : quadraticMap (p a) z = g a) :
    ∃ V ∈ 𝓝 a, V ⊆ U ∧ ∃ h : ℂ → ℂ, DifferentiableOn ℂ h V ∧ h a = z ∧
      ∀ b ∈ V, quadraticMap (p b) (h b) = g b := by
  have hdiff := hg.sub hp
  have hne : (g - p) a ≠ 0 := by
    rw [Pi.sub_apply, ← he]
    simpa [quadraticMap, MLC.f] using hz
  have hcont := (hdiff.continuousOn.continuousAt hu).preimage_mem_nhds
    (isOpen_compl_singleton.mem_nhds hne)
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (inter_mem hu hcont)
  let V := ball a r
  have ha : a ∈ V := mem_ball_self hr
  have hsub : V ⊆ U := hs.trans inter_subset_left
  have hn : 0 ∉ (g - p) '' V := by
    rintro ⟨b, hb, he⟩
    exact (hs hb).2 he
  have hv := (convex_ball a r).isSimplyConnected ⟨a, ha⟩
  obtain ⟨k, hk, hsq⟩ := (hv.hasHolomorphicSquareRoots isOpen_ball).exists_differentiableOn_sq_eq
    (hdiff.mono hsub) hn
  have he' : (g - p) a = quadraticMap 0 z := by
    rw [Pi.sub_apply, ← he]
    simp [quadraticMap, MLC.f]
  obtain ⟨h, hh, h₀, h₁⟩ := exists_quadratic_lift_of_sqrt ha he' hk
    (fun b hb ↦ by rw [sub_zero]; exact hsq hb)
  refine ⟨V, ball_mem_nhds _ hr, hsub, h, hh, h₀, fun b hb ↦ ?_⟩
  have h₂ : h b ^ 2 + 0 = g b - p b := h₁ b hb
  rw [add_zero] at h₂
  exact eq_sub_iff_add_eq.mp h₂

/-- Continue any specified noncritical iterated preimage of a
holomorphic target in a holomorphic quadratic family. -/
theorem exists_moving_quadratic_preimage_iterate (hu : U ∈ 𝓝 a)
    (hp : DifferentiableOn ℂ p U) (hg : DifferentiableOn ℂ g U) {n : ℕ}
    (hz : ∀ i < n, (quadraticMap (p a))^[i] z ≠ 0)
    (he : (quadraticMap (p a))^[n] z = g a) :
    ∃ V ∈ 𝓝 a, V ⊆ U ∧ ∃ h : ℂ → ℂ, DifferentiableOn ℂ h V ∧ h a = z ∧
      ∀ b ∈ V, (quadraticMap (p b))^[n] (h b) = g b := by
  induction n generalizing z with
  | zero => exact ⟨U, hu, Subset.rfl, g, hg, he.symm, fun _ _ ↦ rfl⟩
  | succ n ih =>
    rw [iterate_succ_apply] at he
    obtain ⟨W, hw, hs, k, hk, h₀, h₁⟩ := ih (fun i hi ↦ by
      rw [← iterate_succ_apply]; exact hz _ (Nat.succ_lt_succ hi)) he
    obtain ⟨V, hv, ht, h, hh, ha, he⟩ := exists_moving_quadratic_preimage hw
      (hp.mono hs) hk (hz 0 (Nat.succ_pos _)) h₀.symm
    refine ⟨V, hv, ht.trans hs, h, hh, ha, fun b hb ↦ ?_⟩
    rw [iterate_succ_apply, he b hb, h₁ b (ht hb)]

end TopologyByExample
