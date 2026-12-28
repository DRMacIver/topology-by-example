/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointArcBands
public import TopologyByExample.Theorems.FixedPointArcBlend
public import TopologyByExample.Theorems.FixedPointArcSplit
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith

/-!
# Moving towards a nearby arc in two steps

First change the parameters in one family of bands and then those
in the other. The intermediate map may be replaced by an arbitrarily
close embedding. An explicit tolerance keeps the second interpolation
inside its assigned region wherever a significant change remains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

private theorem arc_steps_margin {e : V → X} (he : IsOpenEmbedding e)
    {a : I → V} (ha : Continuous a) {U : Set X} (hu : IsOpen U)
    {S : Set I} (hs : IsClosed S) (h : S ⊆ (e ∘ a) ⁻¹' U) :
    ∃ r : ℝ, 0 < r ∧ ∀ s ∈ S, ∀ y, dist y (a s) < 6 * r → e y ∈ U := by
  have hsub : a '' S ⊆ e ⁻¹' U := by
    rintro _ ⟨s, hs', rfl⟩
    exact h hs'
  obtain ⟨δ, hδ, hnear⟩ := (hs.isCompact.image ha).exists_cthickening_subset_open
    (hu.preimage he.continuous) hsub
  exact ⟨δ / 6, by linarith, fun s hs y hy ↦
    hnear (mem_cthickening_of_dist_le _ _ _ _ (mem_image_of_mem a hs) (by linarith))⟩

/-- Split a small change of coordinates into two interpolations.
On the second step allow an error in the starting map. -/
theorem two_arc_steps {e : V → X} (he : IsOpenEmbedding e)
    {a : I → V} (ha : Continuous a) (hb : IsEmbedding (e ∘ a)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (U W : Set X) (r : ℝ), IsOpen U ∧ IsOpen W ∧ BoundsMotion U ε ∧
      BoundsMotion W ε ∧ 0 < r ∧ ∀ c : I → V, Continuous c →
      (∀ s, dist (a s) (c s) < r) →
      ∃ g : I → V, Continuous g ∧ (∀ s, c s = a s → g s = a s) ∧
        (∀ s, a s ≠ g s → ∀ t, e (arcBlend t (a s) (g s)) ∈ U) ∧
        ∀ d : I → V, ∀ τ : ℝ, τ ≤ r → (∀ s, dist (d s) (g s) < 3 * τ) →
          ∀ s, 3 * τ ≤ dist (d s) (c s) → ∀ t, e (arcBlend t (d s) (c s)) ∈ W := by
  obtain ⟨U, W, hu, hw, hcov, hU, hW⟩ := arc_motion_cover hb hε
  obtain ⟨S, T, α, hs, ht, hs', ht', hα, h₀, h₁⟩ := two_region_weights
    (hu.preimage hb.continuous) (hw.preimage hb.continuous)
    (fun s ↦ hcov (mem_range_self s))
  obtain ⟨p, hp, hp'⟩ := arc_steps_margin he ha hu hs hs'
  obtain ⟨q, hq, hq'⟩ := arc_steps_margin he ha hw ht ht'
  refine ⟨U, W, min p q, hu, hw, hU, hW, lt_min hp hq, fun c hc hnear ↦ ?_⟩
  let g (s) := arcBlend (α s) (a s) (c s)
  have hg (s) : dist (g s) (a s) < min p q :=
    (arcBlend_left _ _ _).trans_lt (hnear s)
  refine ⟨g, continuous_arcBlend hα ha hc, fun s h ↦ by simp [g, h], fun s h t ↦ ?_,
    fun d τ hτ hd s h t ↦ ?_⟩
  · have h' : s ∈ S := by
      by_contra hn
      exact h (by simp [g, h₀ s hn])
    apply hp' s h'
    have h₁ := (arcBlend_left t (a s) (g s)).trans_lt
      ((dist_comm _ _).trans_lt (hg s))
    exact h₁.trans (by linarith [min_le_left p q])
  · have h' : s ∈ T := by
      by_contra hn
      have heq : g s = c s := by simp [g, h₁ s hn]
      exact h.not_gt (heq ▸ hd s)
    apply hq' s h'
    have h₁ := arcBlend_right t (d s) (c s)
    have h₂ := (lt_min_iff.mp (hnear s)).2
    have h₃ := (lt_min_iff.mp (hg s)).2
    linarith only [h₁, h₂, h₃, hd s, hτ.trans (min_le_right p q), dist_comm (a s) (c s),
      dist_triangle (d s) (g s) (a s), dist_triangle (d s) (a s) (c s),
      dist_triangle (arcBlend t (d s) (c s)) (c s) (a s)]

end TopologyByExample.FixedPointIndex
