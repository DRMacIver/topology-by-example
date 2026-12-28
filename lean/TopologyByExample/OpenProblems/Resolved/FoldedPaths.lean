/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Closed paths in hereditarily unicoherent spaces

Let `p` be a path in a hereditarily unicoherent continuum which begins and ends at the same point
and takes each value at most twice. Then the path is folded: there is an order-reversing involution
`σ` of its interval with `p (σ s) = p s`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.FoldedPaths

open OpenProblems

variable {Y : Type*} [TopologicalSpace Y] {p : ℝ → Y} {e l : ℝ}

private theorem piece (hp : Continuous p) {a b : ℝ} (h : a ≤ b) :
    IsCompact (p '' Icc a b) ∧ IsConnected (p '' Icc a b) :=
  ⟨isCompact_Icc.image hp, (isConnected_Icc h).image _ hp.continuousOn⟩

/-- A subcontinuum which contains the ends of an arc contains the arc. -/
theorem mem_of_ends (hY : IsHereditarilyUnicoherent Y) (hp : Continuous p) {a b c : ℝ}
    (hi : InjOn p (Icc a b)) (hc : c ∈ Icc a b) {B : Set Y} (hB : IsCompact B ∧ IsConnected B)
    (ha : p a ∈ B) (hb : p b ∈ B) : p c ∈ B := by
  have := hY.1.2.2.2
  have hab := hc.1.trans hc.2
  have h1 := isPreconnected_closed_iff.mp (hY.2 _ _ (piece hp hab) hB) _ _
    (piece hp hc.1).1.isClosed (piece hp hc.2).1.isClosed
    (inter_subset_left.trans (by rw [← image_union, Icc_union_Icc_eq_Icc hc.1 hc.2]))
    ⟨p a, ⟨mem_image_of_mem p (left_mem_Icc.mpr hab), ha⟩,
      mem_image_of_mem p (left_mem_Icc.mpr hc.1)⟩
    ⟨p b, ⟨mem_image_of_mem p (right_mem_Icc.mpr hab), hb⟩,
      mem_image_of_mem p (right_mem_Icc.mpr hc.2)⟩
  obtain ⟨y, ⟨-, hyB⟩, ⟨s, hs, rfl⟩, t, ht, hts⟩ := h1
  have h2 : t = s := hi ⟨hc.1.trans ht.1, ht.2⟩ ⟨hs.1, hs.2.trans hc.2⟩ hts
  rwa [le_antisymm (h2 ▸ ht.1) hs.2]

/-- If a path meets a subcontinuum only at its ends, then it is closed. -/
theorem closed_of_excursion (hY : IsHereditarilyUnicoherent Y) (hp : Continuous p) (h : e ≤ l)
    {B : Set Y} (hB : IsCompact B ∧ IsConnected B) (he : p e ∈ B) (hl : p l ∈ B)
    (ho : ∀ s ∈ Ioo e l, p s ∉ B) : p e = p l := by
  have := hY.1.2.2.2
  by_contra hne
  have h1 := isPreconnected_closed_iff.mp (hY.2 _ _ (piece hp h) hB) {p e} {p l}
    isClosed_singleton isClosed_singleton ?_
    ⟨p e, ⟨mem_image_of_mem p (left_mem_Icc.mpr h), he⟩, rfl⟩
    ⟨p l, ⟨mem_image_of_mem p (right_mem_Icc.mpr h), hl⟩, rfl⟩
  · obtain ⟨y, -, h2, h3⟩ := h1
    exact hne (h2.symm.trans h3)
  · rintro _ ⟨⟨s, hs, rfl⟩, hsB⟩
    rcases hs.1.eq_or_lt with rfl | h2
    · exact .inl rfl
    rcases hs.2.eq_or_lt with rfl | h3
    · exact .inr rfl
    · exact absurd hsB (ho s ⟨h2, h3⟩)

private theorem exists_common (hY : IsHereditarilyUnicoherent Y) (hp : Continuous p)
    (hel : p e = p l) {a b c d : ℝ} (ha : e ≤ a) (hb : b ≤ l) (hcd : c ≤ d)
    (hac : p a ∈ p '' Icc c d) (hbc : p b ∈ p '' Icc c d) :
    ∃ s₁ ∈ Icc e a, ∃ s₂ ∈ Icc b l, ∃ s₃ ∈ Icc c d, p s₁ = p s₃ ∧ p s₂ = p s₃ := by
  have := hY.1.2.2.2
  have h1 := isPreconnected_closed_iff.mp (hY.2 (p '' Icc e a ∪ p '' Icc b l) _
    ⟨(piece hp ha).1.union (piece hp hb).1, (piece hp ha).2.union
      ⟨p e, mem_image_of_mem p (left_mem_Icc.mpr ha), hel ▸ mem_image_of_mem p
        (right_mem_Icc.mpr hb)⟩ (piece hp hb).2⟩ (piece hp hcd)) _ _
    (piece hp ha).1.isClosed (piece hp hb).1.isClosed inter_subset_left
    ⟨p a, ⟨.inl (mem_image_of_mem p (right_mem_Icc.mpr ha)), hac⟩,
      mem_image_of_mem p (right_mem_Icc.mpr ha)⟩
    ⟨p b, ⟨.inr (mem_image_of_mem p (left_mem_Icc.mpr hb)), hbc⟩,
      mem_image_of_mem p (left_mem_Icc.mpr hb)⟩
  obtain ⟨y, ⟨-, s₃, h3, rfl⟩, ⟨s₁, h1, h13⟩, s₂, h2, h23⟩ := h1
  exact ⟨s₁, h1, s₂, h2, s₃, h3, h13, h23⟩

/-- If the first times of two values are different, then their last times are in reversed order. -/
private theorem nested (hY : IsHereditarilyUnicoherent Y) (hp : Continuous p) (hel : p e = p l)
    (h2 : ∀ s₁ ∈ Icc e l, ∀ s₂ ∈ Icc e l, ∀ s₃ ∈ Icc e l, p s₁ = p s₂ → p s₂ = p s₃ →
      s₁ = s₂ ∨ s₁ = s₃ ∨ s₂ = s₃) {a a' b b' : ℝ} (ha : e ≤ a) (ha' : a ≤ a') (hb : b ≤ b')
    (hb' : b' ≤ l) (haa : p a = p a') (hbb : p b = p b')
    (hamax : ∀ s ∈ Icc e l, p s = p a → s ≤ a') (hbmin : ∀ s ∈ Icc e l, p s = p b → b ≤ s)
    (hab : a < b) : b' < a' := by
  by_contra! hle
  have hcd : min a' b ≤ max a' b := min_le_max
  obtain ⟨s₁, h₁, s₂, h₂, s₃, h₃, h13, h23⟩ := exists_common hY hp hel ha hb' hcd
    (haa ▸ mem_image_of_mem p ⟨min_le_left _ _, le_max_left _ _⟩)
    (hbb ▸ mem_image_of_mem p ⟨min_le_right _ _, le_max_right _ _⟩)
  have h4 : a ≤ min a' b := le_min ha' hab.le
  have h5 : max a' b ≤ b' := max_le hle hb
  have hs₁ : s₁ ∈ Icc e l := ⟨h₁.1, by linarith [h₁.2]⟩
  have hs₂ : s₂ ∈ Icc e l := ⟨by linarith [h₂.1], h₂.2⟩
  have hs₃ : s₃ ∈ Icc e l := ⟨by linarith [h₃.1], by linarith [h₃.2]⟩
  rcases h2 s₁ hs₁ s₃ hs₃ s₂ hs₂ h13 h23.symm with h | h | h
  · have h6 : s₁ = a := le_antisymm h₁.2 (by linarith [h₃.1])
    have h7 := hamax s₂ hs₂ (by rw [h23, ← h13, h6])
    have h8 : a' = b' := le_antisymm hle (h₂.1.trans h7)
    have h9 := hbmin a ⟨ha, by linarith⟩ (by rw [haa, hbb, h8])
    linarith
  · linarith [h₁.2, h₂.1]
  · have h6 : s₂ = b' := le_antisymm (by linarith [h₃.2]) h₂.1
    have h7 := hbmin s₁ hs₁ (by rw [h13, ← h23, h6, hbb])
    linarith [h₁.2]

/-- A closed path which takes each value at most twice is folded. -/
theorem exists_flip (hY : IsHereditarilyUnicoherent Y) (hp : Continuous p) (hel : p e = p l)
    (h2 : ∀ s₁ ∈ Icc e l, ∀ s₂ ∈ Icc e l, ∀ s₃ ∈ Icc e l, p s₁ = p s₂ → p s₂ = p s₃ →
      s₁ = s₂ ∨ s₁ = s₃ ∨ s₂ = s₃) :
    ∃ σ : ℝ → ℝ, MapsTo σ (Icc e l) (Icc e l) ∧ StrictAntiOn σ (Icc e l) ∧
      (∀ s ∈ Icc e l, σ (σ s) = s) ∧ ∀ s ∈ Icc e l, p (σ s) = p s := by
  classical
  let σ (s : ℝ) : ℝ := if h : ∃ s' ∈ Icc e l, s' ≠ s ∧ p s' = p s then h.choose else s
  have hσ {s : ℝ} (hs : s ∈ Icc e l) : σ s ∈ Icc e l ∧ p (σ s) = p s ∧
      ∀ s' ∈ Icc e l, p s' = p s → s' = s ∨ s' = σ s := by
    by_cases h : ∃ s' ∈ Icc e l, s' ≠ s ∧ p s' = p s
    · have h1 : σ s = h.choose := dite_eq_left h
      have h3 := h.choose_spec
      rw [h1]
      refine ⟨h3.1, h3.2.2, fun s' hs' h4 ↦ ?_⟩
      rcases h2 s' hs' s hs _ h3.1 h4 h3.2.2.symm with h5 | h5 | h5
      · exact .inl h5
      · exact .inr h5
      · exact absurd h5.symm h3.2.1
    · have h1 : σ s = s := dite_eq_right h
      rw [h1]
      refine ⟨hs, rfl, fun s' hs' h4 ↦ .inl ?_⟩
      by_contra h5
      exact h ⟨s', hs', h5, h4⟩
  have hinv {s : ℝ} (hs : s ∈ Icc e l) : σ (σ s) = s := by
    obtain ⟨h1, h3, h4⟩ := hσ hs
    obtain ⟨h5, h6, h7⟩ := hσ h1
    rcases h7 s hs h3.symm with h | h
    · rw [← h, ← h]
    · exact h.symm
  have hmin {s : ℝ} (hs : s ∈ Icc e l) :
      min s (σ s) ∈ Icc e l ∧ max s (σ s) ∈ Icc e l ∧ p (min s (σ s)) = p s ∧
        p (max s (σ s)) = p s := by
    obtain ⟨h1, h3, h4⟩ := hσ hs
    rcases le_total s (σ s) with h | h
    · rw [min_eq_left h, max_eq_right h]
      exact ⟨hs, h1, rfl, h3⟩
    · rw [min_eq_right h, max_eq_left h]
      exact ⟨h1, hs, h3, rfl⟩
  have hnest {a b : ℝ} (ha : a ∈ Icc e l) (hb : b ∈ Icc e l) (h : min a (σ a) < min b (σ b)) :
      max b (σ b) < max a (σ a) := by
    obtain ⟨h1, h3, h4, h5⟩ := hmin ha
    obtain ⟨h6, h7, h8, h9⟩ := hmin hb
    refine nested hY hp hel h2 h1.1 min_le_max min_le_max h7.2 (h4.trans h5.symm)
      (h8.trans h9.symm) (fun s hs hsa ↦ ?_) (fun s hs hsb ↦ ?_) h
    · rcases (hσ ha).2.2 s hs (hsa.trans h4) with rfl | rfl
      · exact le_max_left _ _
      · exact le_max_right _ _
    · rcases (hσ hb).2.2 s hs (hsb.trans h8) with rfl | rfl
      · exact min_le_left _ _
      · exact min_le_right _ _
  refine ⟨σ, fun s hs ↦ (hσ hs).1, fun a ha b hb hab ↦ ?_, fun s hs ↦ hinv hs,
    fun s hs ↦ (hσ hs).2.1⟩
  rcases lt_trichotomy (min a (σ a)) (min b (σ b)) with h | h | h
  · have h1 := hnest ha hb h
    rcases le_total a (σ a) with h3 | h3
    · rw [max_eq_right h3] at h1
      exact (le_max_right _ _).trans_lt h1
    · rw [max_eq_left h3] at h1
      linarith [le_max_left b (σ b)]
  · have h1 : p a = p b := by rw [← (hmin ha).2.2.1, h, (hmin hb).2.2.1]
    rcases (hσ ha).2.2 b hb h1.symm with rfl | rfl
    · exact absurd hab (lt_irrefl _)
    · rwa [hinv ha]
  · have h1 := hnest hb ha h
    rcases le_total b (σ b) with h3 | h3
    · rw [min_eq_left h3] at h
      linarith [min_le_left a (σ a)]
    · rw [min_eq_right h3] at h
      exact h.trans_le (min_le_right _ _)

/-- Around each point outside a closed set of real numbers there is a gap of the set. -/
theorem exists_gap {C : Set ℝ} (hC : IsClosed C) {r₁ r₂ s : ℝ} (h₁ : r₁ ∈ C) (h₂ : r₂ ∈ C)
    (h₁s : r₁ ≤ s) (hs₂ : s ≤ r₂) (hs : s ∉ C) :
    ∃ e ∈ C, ∃ l ∈ C, r₁ ≤ e ∧ e < s ∧ s < l ∧ l ≤ r₂ ∧ ∀ u ∈ Ioo e l, u ∉ C := by
  have hc₁ : IsCompact (C ∩ Icc r₁ s) := isCompact_Icc.inter_left hC
  have hc₂ : IsCompact (C ∩ Icc s r₂) := isCompact_Icc.inter_left hC
  obtain ⟨e, he, hemax⟩ := hc₁.exists_isGreatest ⟨r₁, h₁, le_rfl, h₁s⟩
  obtain ⟨l, hl, hlmin⟩ := hc₂.exists_isLeast ⟨r₂, h₂, hs₂, le_rfl⟩
  refine ⟨e, he.1, l, hl.1, he.2.1, he.2.2.lt_of_ne (by rintro rfl; exact hs he.1),
    hl.2.1.lt_of_ne (by rintro rfl; exact hs hl.1), hl.2.2, fun u hu huC ↦ ?_⟩
  rcases le_total u s with h | h
  · exact (hemax ⟨huC, he.2.1.trans hu.1.le, h⟩).not_gt hu.1
  · exact (hlmin ⟨huC, h, hu.2.le.trans hl.2.2⟩).not_gt hu.2

end TopologyByExample.FoldedPaths
