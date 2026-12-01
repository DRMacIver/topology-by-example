/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LambdaRemainder

/-!
# Density of the retained remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- An unbounded closed real set has a point of its Stone–Čech hull outside the real image. -/
theorem exists_nonreal_hull_point {A : Set ℝ} (hA : IsClosed A)
    (hu : ¬BddAbove (abs '' A)) :
    ∃ p ∈ closure (stoneCechUnit '' A), p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ) := by
  by_contra! hn
  have hcompact := isEmbedding_stoneCechUnit.isInducing.isCompact_preimage'
    isClosed_closure.isCompact hn
  have he : (stoneCechUnit : ℝ → StoneCech ℝ) ⁻¹' closure (stoneCechUnit '' A) = A := by
    exact (isEmbedding_stoneCechUnit.closure_eq_preimage_closure_image A).symm.trans hA.closure_eq
  rw [he] at hcompact
  exact hu (hcompact.bddAbove_image continuous_abs.continuousOn)

/-- Every open neighbourhood of a real remainder point meets the retained remainder of Λ. -/
theorem exists_retained_remainder_mem_open {p : StoneCech ℝ}
    (hp : p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ))
    {W : Set (StoneCech ℝ)} (hW : IsOpen W) (hpW : p ∈ W) :
    ∃ q ∈ W, q ∉ range (stoneCechUnit : ℝ → StoneCech ℝ) ∧ q ∈ range inclusion := by
  obtain ⟨V, hV, hpV, hVW⟩ := normal_exists_closure_subset isClosed_singleton hW
    (singleton_subset_iff.2 hpW)
  let D := range (Nat.cast : ℕ → ℝ)
  have hdense : DenseRange ((stoneCechUnit : ℝ → StoneCech ℝ) ∘
      (Subtype.val : ↑(Dᶜ) → ℝ)) :=
    denseRange_stoneCechUnit.comp
      ((countable_range (Nat.cast : ℕ → ℝ)).dense_compl ℝ).denseRange_subtypeVal
      continuous_stoneCechUnit
  have hex (n : ℕ) : ∃ x : ℝ, x ∉ D ∧ stoneCechUnit x ∈ V ∧ (n : ℝ) < |x| := by
    let K := stoneCechUnit '' Icc (-(n : ℝ)) n
    have hK : IsClosed K := (isCompact_Icc.image continuous_stoneCechUnit).isClosed
    have hpK : p ∉ K := by
      rintro ⟨x, _, hx⟩
      exact hp ⟨x, hx⟩
    obtain ⟨_, ⟨hxV, hxK⟩, ⟨x, rfl⟩⟩ := hdense.inter_open_nonempty (V \ K)
      (hV.inter hK.isOpen_compl) ⟨p, hpV (mem_singleton p), hpK⟩
    refine ⟨x.val, x.property, hxV, ?_⟩
    by_contra hn
    exact hxK ⟨x.val, abs_le.1 (not_lt.1 hn), rfl⟩
  choose x hxD hxV hxlarge using hex
  have hxclosed : IsClosed (range x) := by
    apply isClosed_range_of_not_tendsto
    intro l φ hφ hc
    have hn : Tendsto (fun n ↦ (φ n : ℝ)) atTop atTop :=
      tendsto_natCast_atTop_atTop.comp hφ.tendsto_atTop
    have ht : Tendsto (fun n ↦ |x (φ n)|) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ (hxlarge (φ n)).le) hn
    exact not_tendsto_atTop_of_tendsto_nhds (continuous_abs.continuousAt.tendsto.comp hc) ht
  have hxdis : Disjoint (range x) D := by
    apply disjoint_left.2
    rintro _ ⟨n, rfl⟩ hn
    exact hxD n hn
  have hxu : ¬BddAbove (abs '' range x) := by
    rintro ⟨M, hM⟩
    obtain ⟨n, hn⟩ := exists_nat_gt M
    exact (hn.trans (hxlarge n)).not_ge (hM ⟨x n, mem_range_self n, rfl⟩)
  obtain ⟨q, hq, hqnon⟩ := exists_nonreal_hull_point hxclosed hxu
  refine ⟨q, hVW (closure_mono ?_ hq), hqnon, hull_subset_range_inclusion hxclosed hxdis hq⟩
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  exact hxV n

/-- The ambient closure of Λ minus its real subspace is the entire real Stone–Čech remainder. -/
theorem closure_remainder_image :
    closure (inclusion '' (range real)ᶜ) = (range (stoneCechUnit : ℝ → StoneCech ℝ))ᶜ := by
  apply le_antisymm
  · apply closure_minimal
    · rintro _ ⟨x, hx, rfl⟩
      intro hr
      have hm : x ∈ inclusion ⁻¹' range (stoneCechUnit : ℝ → StoneCech ℝ) := hr
      rw [preimage_range_real_unit] at hm
      exact hx hm
    · exact isOpen_range_real_unit.isClosed_compl
  · intro p hp
    apply mem_closure_iff.2
    intro W hW hpW
    obtain ⟨q, hqW, hq, ⟨x, rfl⟩⟩ := exists_retained_remainder_mem_open hp hW hpW
    refine ⟨inclusion x, hqW, x, ?_, rfl⟩
    rintro ⟨r, rfl⟩
    exact hq ⟨r, rfl⟩

end TopologyByExample.GillmanJerisonLambda
