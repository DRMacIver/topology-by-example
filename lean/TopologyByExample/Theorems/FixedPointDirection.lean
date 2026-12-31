/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointProgress
public import TopologyByExample.Theorems.FixedPointPartialChart
public import TopologyByExample.Theorems.FixedPointLineIsotopy
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# Integrating local directions using scalar tests

For each point, choose a chart and a nonzero direction. A local test at a point must
increase on all nearby segments in the directions prescribed at nearby points,
although the segments can belong to different charts. No differentiable structure
is required for this criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex

open scoped unitInterval

variable {X E : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

private theorem move_in_direction (e : OpenPartialHomeomorph X E)
    {b : X} (hb : b ∈ e.source) {v : E} (hv : v ≠ 0) {δ : ℝ} (hδ : 0 < δ) :
    ∃ U ∈ 𝓝 b, U ⊆ ball b δ ∧ ∃ H : Isotopy X, (∀ t z, z ∉ U → H.map t z = z) ∧
      ∀ t : I, t ≠ 0 → ∀ z ∈ U, ∃ a : ℝ, 0 < a ∧ e (H.map t z) - e z = a • v := by
  have hn : e.target ∩ e.symm ⁻¹' ball b δ ∈ 𝓝 (e b) :=
    (e.isOpen_inter_preimage_symm isOpen_ball).mem_nhds
      ⟨e.map_source hb, by rw [mem_preimage, e.left_inv hb]; exact mem_ball_self hδ⟩
  obtain ⟨r, hr, hr'⟩ := nhds_basis_closedBall.mem_iff.mp hn
  have hk : closedBall (e b) r ⊆ e.target := hr'.trans inter_subset_left
  have ho := ball_subset_closedBall.trans hk
  obtain ⟨F, hf, hm⟩ := line_isotopy (e b) v hv hr
  obtain ⟨H, hH, hfix⟩ := extend_partial_chart e (isCompact_closedBall _ _) hk F
    (fun t z hz ↦ hf t z (fun h ↦ hz (ball_subset_closedBall h)))
  refine ⟨e.symm '' ball (e b) r, (e.isOpen_image_symm_of_subset_target isOpen_ball ho).mem_nhds
    ⟨_, mem_ball_self hr, e.left_inv hb⟩, ?_, H, ?_, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    exact (hr' (ball_subset_closedBall hy)).2
  · intro t z hz
    by_cases h : z ∈ e.symm '' closedBall (e b) r
    · obtain ⟨y, hy, rfl⟩ := h
      rw [hH t _ (e.map_target (hk hy)), e.right_inv (hk hy),
        hf t y (fun h' ↦ hz (mem_image_of_mem _ h'))]
    · exact hfix t z h
  · rintro t ht _ ⟨y, hy, rfl⟩
    rw [hH t _ (e.map_target (ho hy)), e.right_inv (ho hy), e.right_inv (ho (F.preserves hf t hy))]
    exact hm t ht y hy

/-- Nonzero chart directions yielding common local increasing functions give
arbitrarily small isotopies moving all points at every positive time. -/
theorem small_isotopy_of_directions (e : X → OpenPartialHomeomorph X E)
    (v : X → E) (he : ∀ b, b ∈ (e b).source) (hv : ∀ b, v b ≠ 0)
    (h : ∀ x, ∃ U ∈ 𝓝 x, ∃ l : X → ℝ, ∀ b ∈ U, ∀ z ∈ U, ∀ w ∈ U, ∀ a : ℝ,
      0 < a → e b w - e b z = a • v b → l z < l w)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ t : I, t ≠ 0 → ∀ x, H.map t x ≠ x := by
  choose U hU l hl using h
  obtain ⟨δ, hδ, hd⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := X))
    (fun x ↦ isOpen_interior (s := U x))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hU x)⟩)
  choose j hj using fun y ↦ hd y (mem_univ y)
  have hnear (x : X) : ball x δ ⊆ U (j x) := (hj x).trans interior_subset
  suffices ∀ b ∈ (univ : Set X), ∃ V ∈ 𝓝 b, ∃ H : Isotopy X, H.Advances (l ∘ j) V by
    obtain ⟨H, hH⟩ := Isotopy.advances_on_compact isCompact_univ this
    exact Isotopy.small_of_advances hH hε
  intro b _
  obtain ⟨V, hV, hVB, H, hH, hm⟩ := move_in_direction (e b) (he b) (hv b) (half_pos hδ)
  refine ⟨V, hV, H, fun x ↦ ?_⟩
  have hs : ∀ᶠ p : I × X in 𝓝 (0, x), H.map p.1 p.2 ∈ ball x δ :=
    H.continuous.continuousAt (x := (0, x)) (isOpen_ball.mem_nhds
      (by simpa only [H.start] using mem_ball_self (x := x) hδ))
  have ht : ∀ᶠ p : I × X in 𝓝 (0, x), p.2 ∈ ball x (δ / 2) :=
    continuousAt_snd (p := (0, x)) (ball_mem_nhds _ (half_pos hδ))
  filter_upwards [hs, ht] with ⟨t, y⟩ hs' hy
  by_cases h₀ : t = 0
  · exact Or.inl ⟨h₀.symm ▸ H.start y, Or.inl h₀⟩
  by_cases hy' : y ∈ V
  · have hb : b ∈ ball x δ := by
      rw [mem_ball]
      have hby := mem_ball.mp (hVB hy')
      rw [dist_comm] at hby
      exact (dist_triangle _ y _).trans_lt
        ((add_lt_add hby (mem_ball.mp hy)).trans_eq (add_halves _))
    obtain ⟨a, ha, heq⟩ := hm t h₀ y hy'
    exact Or.inr (hl (j x) b (hnear x hb) y
      (hnear x (ball_subset_ball (half_le_self hδ.le) hy)) _ (hnear x hs') a ha heq)
  · exact Or.inl ⟨hH t _ hy', Or.inr hy'⟩

end TopologyByExample.FixedPointIndex
