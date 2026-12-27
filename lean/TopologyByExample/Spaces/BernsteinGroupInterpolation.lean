/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupFactor
public import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Tactic.Positivity

/-!
# Interpolation near a point of the graph

Away from a finite set of inputs, the graph of a homeomorphism
can be made to pass through any nearby point by a small analytic
perturbation which vanishes at the old inputs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

/-- A bounded analytic function with precisely the specified finite zero set. -/
theorem packet {S : Set ℝ} (hs : S.Finite) :
    ∃ (c : ℝ) (q : ℝ → ℝ), Bound c q ∧ ∀ x, q x = 0 ↔ x ∈ S := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨1, _, Bound.one, by simp⟩
  | @insert a S _ _ ih =>
    obtain ⟨c, q, hq, hz⟩ := ih
    refine ⟨_, _, (bound_factor a).mul hq, fun x ↦ ?_⟩
    simp only [mul_eq_zero, kernel_eq_zero, sub_eq_zero, hz, mem_insert_iff]

theorem Bound.continuous {c : ℝ} {f : ℝ → ℝ} (h : Bound c f) : Continuous f := by
  have hl : LipschitzWith ⟨c, h.nonneg⟩ f := LipschitzWith.of_dist_le_mul fun x y ↦ by
    rw [Real.dist_eq, Real.dist_eq]
    exact h.lip x y
  exact hl.continuous

/-- An admissible correction to the current map, matching a specified pair. -/
def CanMatch (h : ℝ → ℝ) (S : Set ℝ) (ε x y : ℝ) : Prop :=
  x ∉ S ∧ ∃ f : ℝ → ℝ, Bound ε f ∧ (∀ a ∈ S, f a = 0) ∧ h x + f x = y

variable (h : ℝ ≃ₜ ℝ) {S : Set ℝ} {ε x y : ℝ}

theorem near (hs : S.Finite) (he : 0 < ε) (hx : x ∉ S) :
    ∀ᶠ p : ℝ × ℝ in 𝓝 (x, h x), CanMatch h S ε p.1 p.2 := by
  obtain ⟨c, q, hq, hz⟩ := packet hs
  have hn : q x ≠ 0 := mt (hz x).mp hx
  let d (p : ℝ × ℝ) := (p.2 - h p.1) / q p.1
  have hn' : Continuous (fun p : ℝ × ℝ ↦ q p.1) := hq.continuous.comp continuous_fst
  have hd : ContinuousAt d (x, h x) :=
    (continuous_snd.sub (h.continuous.comp continuous_fst)).continuousAt.div
      hn'.continuousAt hn
  have he' : ∀ᶠ p in 𝓝 (x, h x), |d p| * c < ε :=
    (hd.abs.mul_const c).eventually (gt_mem_nhds (by simpa [d] using he))
  filter_upwards [he', hn'.continuousAt.eventually (eventually_ne_nhds hn)] with p hp hu
  refine ⟨mt (hz _).mpr hu, _, (hq.scale (d p)).mono hp.le, ?_, ?_⟩
  · intro a ha
    rw [(hz a).mpr ha, mul_zero]
  · change h p.1 + (p.2 - h p.1) / q p.1 * q p.1 = p.2
    rw [div_mul_cancel₀ _ hu, add_sub_cancel]

theorem forward (hs : S.Finite) (he : 0 < ε) (hx : x ∉ S) :
    ∀ᶠ y in 𝓝 (h x), CanMatch h S ε x y :=
  (continuous_const.prodMk continuous_id).continuousAt.eventually (near h hs he hx)

theorem backward (hs : S.Finite) (he : 0 < ε) (hy : y ∉ h '' S) :
    ∀ᶠ x in 𝓝 (h.symm y), CanMatch h S ε x y := by
  have hx : h.symm y ∉ S := fun hm ↦ hy ⟨_, hm, h.apply_symm_apply y⟩
  have hn := near h hs he hx
  rw [h.apply_symm_apply] at hn
  exact (continuous_id.prodMk continuous_const).continuousAt.eventually hn

end TopologyByExample.BernsteinGroup
