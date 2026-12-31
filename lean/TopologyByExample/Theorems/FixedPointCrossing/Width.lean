/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Analysis.Convex.Segment
import Mathlib.Tactic.Linarith

/-!
# A continuous margin around a strip

Take the distance to the closed set of transverse and vertical offsets
for which some point of the translated segment leaves an open set.
The margin is allowed to vanish where the two graphs coincide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Crossing

open Metric

variable {l r : ℝ → ℝ} {U : Set (ℝ × ℝ × ℝ)}

/-- Parametrise a closed interval by a fixed unit interval. -/
theorem height_range {u v : ℝ} (hu : u ≤ v) :
    (fun q : ℝ ↦ (1 - q) * u + q * v) '' Icc (0 : ℝ) 1 = Icc u v := by
  simpa [segment_eq_Icc hu] using (segment_eq_image ℝ u v).symm

/-- A translated family of closed intervals stays inside an open set
under sufficiently small changes of the three parameters. -/
theorem intervals_open (hl : Continuous l) (hr : Continuous r) (hle : ∀ s, l s ≤ r s)
    (ho : IsOpen U) :
    IsOpen {p : ℝ × ℝ × ℝ | ∀ z ∈ Icc (l p.1) (r p.1), (p.1, p.2.1, p.2.2 + z) ∈ U} := by
  let F (q : (ℝ × ℝ × ℝ) × ℝ) :=
    (q.1.1, q.1.2.1, q.1.2.2 + ((1 - q.2) * l q.1.1 + q.2 * r q.1.1))
  have hF : Continuous F := by unfold F; fun_prop
  apply isOpen_iff_mem_nhds.mpr
  intro p hp
  have hs : {p} ×ˢ Icc (0 : ℝ) 1 ⊆ F ⁻¹' U := by
    rintro ⟨u, x⟩ ⟨hu : u = p, hx⟩
    subst u
    exact hp _ ((height_range (hle _)) ▸ mem_image_of_mem _ hx)
  obtain ⟨V, W, hv, _, hV, hW, hsub⟩ := generalized_tube_lemma
    isCompact_singleton isCompact_Icc (ho.preimage hF) hs
  refine mem_of_superset (hv.mem_nhds (hV rfl)) fun y hy z hz ↦ ?_
  rw [← height_range (hle _)] at hz
  obtain ⟨q, hq, rfl⟩ := hz
  exact @hsub (y, q) ⟨hy, hW hq⟩

private theorem radius (ho : IsOpen U) :
    ∃ d : ℝ → ℝ, Continuous d ∧ (∀ s, 0 ≤ d s) ∧
      (∀ s, (s, 0, 0) ∈ U → 0 < d s) ∧ ∀ s w u, |w| < d s → |u| < d s → (s, w, u) ∈ U := by
  rcases (Uᶜ).eq_empty_or_nonempty with hu | hu
  · exact ⟨fun _ ↦ 1, continuous_const, fun _ ↦ zero_le_one, fun _ _ ↦ zero_lt_one,
      fun s w u _ _ ↦ by
        by_contra hn
        have hm : (s, w, u) ∈ Uᶜ := hn
        rw [hu] at hm
        exact hm.elim⟩
  refine ⟨fun s ↦ infDist (s, 0, 0) Uᶜ,
    (continuous_infDist_pt _).comp (by fun_prop), fun _ ↦ infDist_nonneg,
    fun s hs ↦ (ho.isClosed_compl.notMem_iff_infDist_pos hu).mp (fun h ↦ h hs),
    fun s w u hw hu' ↦ ?_⟩
  by_contra hn
  have h := infDist_le_dist_of_mem (x := (s, 0, 0)) (show (s, w, u) ∈ Uᶜ from hn)
  rw [Prod.dist_eq, dist_self, Prod.dist_eq, Real.dist_eq, Real.dist_eq, zero_sub, zero_sub,
    abs_neg, abs_neg] at h
  exact (max_lt ((abs_nonneg _).trans_lt hw) (max_lt hw hu')).not_ge h

/-- Enlarge every nontrivial segment transversely and vertically by
a continuously varying positive margin. -/
theorem strip_width (hl : Continuous l) (hr : Continuous r) (hle : ∀ s, l s ≤ r s)
    (ho : IsOpen U) (hs : ∀ s, l s < r s → ∀ z ∈ Icc (l s) (r s), (s, 0, z) ∈ U) :
    ∃ d : ℝ → ℝ, Continuous d ∧ (∀ s, 0 ≤ d s) ∧ (∀ s, l s < r s → 0 < d s) ∧
      ∀ s w z, |w| < d s → l s - d s < z → z < r s + d s → (s, w, z) ∈ U := by
  obtain ⟨d, hd, h₀, hpos, h⟩ := radius (intervals_open hl hr hle ho)
  refine ⟨d, hd, h₀, fun s ht ↦ hpos s (fun z hz ↦ ?_), fun s w z hw h₁ h₂ ↦ ?_⟩
  · simpa using hs s ht z hz
  let u := min (r s) (max (l s) z)
  have hu : u ∈ Icc (l s) (r s) := ⟨le_min (hle _) (le_max_left _ _), min_le_left _ _⟩
  have hp := (abs_nonneg _).trans_lt hw
  have h₃ : z - d s < u := lt_min (by linarith only [h₂])
    (lt_max_of_lt_right (by linarith only [hp]))
  have h₄ : u < z + d s :=
    (min_le_right _ _).trans_lt (max_lt (by linarith only [h₁]) (by linarith only [hp]))
  have h' := h s w (z - u) hw
    (abs_lt.mpr ⟨by linarith only [h₄], by linarith only [h₃]⟩) u hu
  simpa using h'

end TopologyByExample.FixedPointIndex.Crossing
