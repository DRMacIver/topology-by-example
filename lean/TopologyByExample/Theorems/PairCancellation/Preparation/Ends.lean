/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Tent
import Mathlib.Tactic.Linarith

/-!
# Choosing the active interval and its destination

Cut the initial arc at two points in the stationary neighbourhoods.
The advanced position of the closed middle interval stays strictly
to the right of the first cut and away from the final endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X} {W : Set X}
  {G : Isotopy X} {u v : ℝ}

private theorem tail_parameters {U : Set ℝ} (ho : IsOpen U) (h₀ : 0 ∈ U) (h₁ : 1 ∈ U) :
    ∃ u v : ℝ, 0 < u ∧ u < v ∧ v < 1 ∧ ∀ s ∈ Icc (0 : ℝ) 1, s ∉ Ioo u v → s ∈ U := by
  obtain ⟨δ, hδ, hl⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds h₀)
  obtain ⟨ε, hε, hr⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds h₁)
  obtain ⟨u, hu, hu'⟩ := exists_between (lt_min hδ (show (0 : ℝ) < 1 / 2 by norm_num))
  obtain ⟨d, hd, hd'⟩ := exists_between (lt_min hε (show (0 : ℝ) < 1 / 2 by norm_num))
  obtain ⟨huδ, hu₂⟩ := lt_min_iff.mp hu'
  obtain ⟨hdε, hd₂⟩ := lt_min_iff.mp hd'
  refine ⟨u, 1 - d, hu, by linarith, by linarith, fun s hs h ↦ ?_⟩
  by_cases hsu : s ≤ u
  · apply hl
    rw [mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg hs.1]
    exact hsu.trans_lt huδ
  have hsd : 1 - d ≤ s := le_of_not_gt fun h' ↦ h ⟨lt_of_not_ge hsu, h'⟩
  apply hr
  rw [mem_ball, Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr hs.2)]
  linarith

theorem cut_tails (he : IsOpenEmbedding e) (hw : IsOpen W) (h₀ : e 0 ∈ W)
    (h₁ : e (1, 0) ∈ W) (hr : Radial f e) :
    ∃ u v : ℝ, 0 < u ∧ u < v ∧ v < 1 ∧
      ∀ s ∈ Icc (0 : ℝ) 1, s ∉ Ioo u v → f (e (s, 0)) ∈ W := by
  let β (s : ℝ) := f (e (s, 0))
  have hc : Continuous β :=
    f.continuous.comp (he.continuous.comp (continuous_id.prodMk continuous_const))
  apply tail_parameters (hw.preimage hc)
  · change f (e 0) ∈ W
    rw [hr.zero]
    exact h₀
  change f (e (1, 0)) ∈ W
  rw [hr.one]
  exact h₁

/-- A longer interval whose interior contains the advanced middle part. -/
theorem destination (he : IsOpenEmbedding e) (hu : 0 < u) (hv : v < 1)
    (h₁ : G.map 1 (e (1, 0)) = e (1, 0)) (hr : Radial f e)
    (hm : Advances (G.map 1 ∘ f) e) :
    ∃ b : ℝ, v < b ∧ b < 1 ∧ ∀ s ∈ Icc u v, ∃ t ∈ Ioo u b,
      G.map 1 (f (e (s, 0))) = e (t, 0) := by
  let α (s : ℝ) := e (s, 0)
  let K := (G.map 1 ∘ f ∘ α) '' Icc u v
  have ha : Continuous α := he.continuous.comp (continuous_id.prodMk continuous_const)
  have hk : IsCompact K :=
    isCompact_Icc.image ((G.map 1).continuous.comp (f.continuous.comp ha))
  have hne : α 1 ∉ K := by
    rintro ⟨s, hs, hs'⟩
    have h : f (α s) = f (α 1) := by
      apply (G.map 1).injective
      exact hs'.trans ((congrArg (G.map 1) hr.one).trans h₁).symm
    have h' : s = 1 := congrArg Prod.fst (he.injective (f.injective h))
    exact (hs.2.trans_lt hv).ne h'
  obtain ⟨ε, hε, hd⟩ := Metric.mem_nhds_iff.mp
    ((hk.isClosed.isOpen_compl.preimage ha).mem_nhds hne)
  obtain ⟨b, hb, hb'⟩ := exists_between (max_lt hv (sub_lt_self (1 : ℝ) hε))
  refine ⟨b, (le_max_left _ _).trans_lt hb, hb', fun s hs ↦ ?_⟩
  have hs' : s ∈ Ioo (0 : ℝ) 1 := ⟨hu.trans_le hs.1, hs.2.trans_lt hv⟩
  obtain ⟨t, ht, heq, hadv⟩ := hm s (Ioo_subset_Icc_self hs')
  refine ⟨t, ⟨hs.1.trans_lt (hadv hs'), ?_⟩, heq⟩
  by_contra! ht'
  have h : t ∈ ball (1 : ℝ) ε := by
    rw [mem_ball, Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr ht.2)]
    linarith [(le_max_right _ _).trans_lt hb]
  exact hd h ⟨s, hs, heq⟩

end TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation
