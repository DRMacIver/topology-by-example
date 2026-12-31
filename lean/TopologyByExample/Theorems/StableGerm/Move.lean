/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteTracks.Motion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lifting two paths in one coordinate patch

A translation with a tent cutoff matches the two paths pointwise. The
motion has compact support in the chart, and it is the identity at each
time when both paths agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tracks

variable {X V : Type} [MetricSpace X] [NormedAddCommGroup V] [NormedSpace ℝ V]
    [ProperSpace V] [TietzeExtension.{0, 0} V] {e : V → X}

omit [NormedSpace ℝ V] [ProperSpace V] [TietzeExtension.{0, 0} V] in
private theorem path_coordinates (he : IsOpenEmbedding e) {p : I → X} (hp : Continuous p)
    (h : ∀ t, p t ∈ range e) : ∃ u : C(I, V), ∀ t, e (u t) = p t := by
  let a := he.isEmbedding.toHomeomorph
  let q : I → range e := fun t ↦ ⟨p t, h t⟩
  have hq : Continuous q := hp.subtype_mk _
  exact ⟨⟨a.symm ∘ q, a.symm.continuous.comp hq⟩,
    fun t ↦ congrArg Subtype.val (a.apply_symm_apply (q t))⟩

/-- In an open chart, any two paths with the same starting point can
be matched by an isotopy stationary whenever the paths agree. -/
theorem match_in_chart (he : IsOpenEmbedding e) {p q : I → X}
    (hp : Continuous p) (hq : Continuous q) (h₀ : p 0 = q 0)
    (h₁ : ∀ t, p t ∈ range e) (h₂ : ∀ t, q t ∈ range e) :
    ∃ G : Isotopy X, (∃ K, IsCompact K ∧ K ⊆ range e ∧ G ∈ Isotopy.supportedIn K) ∧
      (∀ t, G.map t (p t) = q t) ∧ ∀ t, p t = q t → ∀ y, G.map t y = y := by
  obtain ⟨u, hu⟩ := path_coordinates he hp h₁
  obtain ⟨v, hv⟩ := path_coordinates he hq h₂
  have h (t) (ht : p t = q t) : u t = v t :=
    he.injective ((hu t).trans (ht.trans (hv t).symm))
  have hd : Continuous fun t ↦ dist (v t) (u t) := v.continuous.dist u.continuous
  obtain ⟨r, hr, hr'⟩ := (isCompact_range hd).isBounded.subset_ball_lt 0 0
  have hdist (t) : dist (v t) (u t) ≤ 2 * r / 2 := by
    have h' := mem_ball_zero_iff.mp (hr' (mem_range_self t))
    rw [Real.norm_of_nonneg dist_nonneg] at h'
    rw [mul_comm, mul_div_cancel_right₀ _ two_ne_zero]
    exact h'.le
  obtain ⟨F, hf, hi, hf'⟩ := matching (mul_pos zero_lt_two hr) (h _ h₀) hdist
  have hk : IsCompact (cthickening (2 * r) (range u)) :=
    (isCompact_range u.continuous).cthickening
  have hs : F ∈ Isotopy.supportedIn (cthickening (2 * r) (range u)) := by
    intro t y hy
    exact hf' t y fun h ↦ hy
      (mem_cthickening_of_dist_le _ _ _ _ (mem_range_self t) (mem_ball.mp h).le)
  obtain ⟨G, hG, hg⟩ := extend_compact_isotopy he hk hs
  refine ⟨G, ⟨_, hk.image he.continuous, image_subset_range .., hG⟩,
    fun t ↦ ?_, fun t ht y ↦ ?_⟩
  · rw [← hu, hg, hf, hv]
  by_cases hy : y ∈ range e
  · obtain ⟨x, rfl⟩ := hy
    rw [hg, hi _ (h _ ht)]
  exact hG t y fun h' ↦ hy (image_subset_range _ _ h')

assert_standard_axioms match_in_chart

end TopologyByExample.FixedPointIndex.Tracks
