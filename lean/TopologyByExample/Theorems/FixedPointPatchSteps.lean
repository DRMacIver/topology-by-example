/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPatchWeights
public import TopologyByExample.Theorems.FixedPointPatchConvex
import Mathlib.Tactic.Linarith

/-!
# Two interpolation steps within the patch

Split a change using an interpolation weight. A significant change
at either stage has its whole straight track in the corresponding
small region and in the open patch. In the second stage allow a
small error from approximation in the first one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {E X : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [MetricSpace X]

/-- Interpolate through the patch in two small regions. In the second
stage the actual intermediate arc d only has to approximate g. -/
theorem two_patch_steps {O : Set X} (ho : IsOpen O) {e : E → X} (he : IsOpenEmbedding e)
    {S : Set I} {p : I → X} {a : I → E} (ha : Continuous a) (hb : IsEmbedding (e ∘ a))
    (ha' : ∀ s, e (a s) ∉ O ↔ s ∈ S) (hfix : EqOn (e ∘ a) p S)
    (hcv : ∀ s ∈ frontier S, ∃ T : Set E, IsOpen T ∧ p s ∈ e '' T ∧ Convex ℝ (T ∩ e ⁻¹' O))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (U W : Set X) (r : ℝ), IsOpen U ∧ IsOpen W ∧ BoundsMotion U ε ∧
      BoundsMotion W ε ∧ 0 < r ∧ ∀ c : I → E, Continuous c → EqOn c a S →
      (∀ s ∉ S, e (c s) ∈ O) → (∀ s, dist (a s) (c s) < r) →
      ∃ g : I → E, Continuous g ∧
        (∀ s, a s ≠ g s → ∀ t, e (arcBlend t (a s) (g s)) ∈ O ∩ U) ∧
        ∀ d : I → E, (∀ s ∉ S, e (d s) ∈ O) → ∀ τ : ℝ, τ ≤ r →
          (∀ s, dist (d s) (g s) < 3 * τ) → ∀ s, 3 * τ ≤ dist (d s) (c s) →
            ∀ t, e (arcBlend t (d s) (c s)) ∈ O ∩ W := by
  obtain ⟨ρ, hρ, hseg⟩ := patch_segments ho he ha ha' hfix hcv
  obtain ⟨U, W, r, α, hu, hw, hU, hW, hr, hrρ, hα, h₀, h₁⟩ := patch_weights he ha hb hε hρ
  refine ⟨U, W, r, hu, hw, hU, hW, hr, fun c hc hca hc' hnear ↦ ?_⟩
  let g s := arcBlend (α s) (a s) (c s)
  have hr' : r < ρ := by linarith
  have hg (s) : dist (g s) (a s) < r := (arcBlend_left _ _ _).trans_lt (hnear s)
  have hg' (s) : dist (g s) (c s) < r := (arcBlend_right _ _ _).trans_lt (hnear s)
  have hgc (s) (hs : s ∈ S) : g s = c s := by simp [g, hca hs]
  have hcρ (s) : dist (c s) (a s) < ρ := (dist_comm _ _).trans_lt ((hnear s).trans hr')
  refine ⟨g, continuous_arcBlend hα ha hc, fun s h t ↦ ?_, fun d hd τ hτ hdist s h t ↦ ?_⟩
  · have hs : s ∉ S := fun hs ↦ h ((hgc _ hs).trans (hca hs)).symm
    have haO : e (a s) ∈ O := not_not.mp (mt (ha' s).mp hs)
    have haa := (dist_self (a s)).trans_lt hρ
    have hgO : e (g s) ∈ O := hseg s hs _ _ haa (hcρ s) haO (hc' _ hs) _
    refine ⟨hseg s hs _ _ haa ((hg s).trans hr') haO hgO t, h₀ s ?_ _ ?_⟩
    · exact fun h' ↦ h (by simp [g, h'])
    exact (arcBlend_left _ _ _).trans_lt ((dist_comm _ _).trans_lt
      ((hg s).trans (by linarith)))
  have hne : g s ≠ c s := fun h' ↦ h.not_gt (h' ▸ hdist s)
  have hs : s ∉ S := fun hs ↦ hne (hgc _ hs)
  have hdρ : dist (d s) (a s) < ρ := by
    linarith only [hdist s, hg s, hτ, hr, hrρ, dist_triangle (d s) (g s) (a s)]
  refine ⟨hseg s hs _ _ hdρ (hcρ s) (hd _ hs) (hc' _ hs) t, h₁ s ?_ _ ?_⟩
  · exact fun h' ↦ hne (by simp [g, h'])
  linarith only [hdist s, hg' s, hr, hτ, hnear s, dist_comm (a s) (c s),
    dist_triangle (d s) (g s) (c s), arcBlend_right t (d s) (c s),
    dist_triangle (arcBlend t (d s) (c s)) (c s) (a s)]

end TopologyByExample.FixedPointIndex
