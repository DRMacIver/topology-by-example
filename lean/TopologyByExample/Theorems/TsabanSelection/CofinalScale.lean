/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.FilterExtension
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# A filter scale of length cf(𝔡)

Restricting the comparison filter to a cofinal set of indices yields a scale. Every
family smaller than the cofinality of the dominating number has a bound modulo the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Order Filter
open scoped Ordinal

namespace TopologyByExample.CardinalCharacteristics.FilterScale

/-- A scale of increasing functions indexed by an initial ordinal, with comparisons
made on sets large for a free filter. -/
structure IsScale {J : Type} [LinearOrder J] (L : Filter ℕ) (f : J → ℕ → ℕ) : Prop where
  /-- The filter is proper. -/
  proper : NeBot L
  /-- The filter contains the cofinite sets. -/
  free : L ≤ atTop
  /-- There are infinitely many indices. -/
  infinite : ℵ₀ ≤ #J
  /-- Every initial segment is small. -/
  small : ∀ i : J, #(Iio i) < #J
  /-- Every sequence enumerates an infinite subset of the natural numbers. -/
  strict : ∀ a, StrictMono (f a)
  /-- The sequence is strictly increasing modulo the filter. -/
  increasing : ∀ a b, a < b → ∀ᶠ n in L, f a n < f b n
  /-- The sequence is cofinal modulo the filter. -/
  cofinal : ∀ g : ℕ → ℕ, ∃ a, ∀ᶠ n in L, g n < f a n

variable {J : Type} [LinearOrder J] {L : Filter ℕ} {f : J → ℕ → ℕ}

/-- When the scale length is regular, every smaller family has a bound modulo the filter. -/
theorem IsScale.bound (h : IsScale L f) (hJ : Order.cof J = #J)
    {I : Type} (hI : #I < #J) (g : I → ℕ → ℕ) :
    ∃ b : ℕ → ℕ, ∀ i, g i ≤ᶠ[L] b := by
  choose a ha using fun i ↦ h.cofinal (g i)
  have hn : ¬IsCofinal (range a) :=
    fun hc ↦ hI.not_ge (hJ.ge.trans ((cof_le hc).trans mk_range_le))
  obtain ⟨b, hb⟩ := not_isCofinal_iff.mp hn
  refine ⟨f b, fun i ↦ ?_⟩
  filter_upwards [ha i, h.increasing _ _ (hb _ (mem_range_self i))] with n h1 h2
  exact (h1.trans h2).le

/-- Later terms also bound a function once a single term bounds it. -/
theorem IsScale.tail (h : IsScale L f) (g : ℕ → ℕ) :
    ∃ a, ∀ b ≥ a, ∀ᶠ n in L, g n < f b n := by
  obtain ⟨a, ha⟩ := h.cofinal g
  refine ⟨a, fun b hb ↦ ?_⟩
  rcases hb.eq_or_lt with rfl | hab
  · exact ha
  · filter_upwards [ha, h.increasing a b hab] with n h1 h2
    exact h1.trans h2

/-- Beating every earlier member of a dominating family gives cofinality modulo the filter. -/
theorem cofinal_of_comparison {d f : DominatingIndex → ℕ → ℕ} (hd : IsDominating (range d))
    (hl : L ≤ atTop) (hf : ∀ a b, a < b → ∀ᶠ n in L, max (f a n) (d a n) < f b n)
    (g : ℕ → ℕ) : ∃ a, ∀ᶠ n in L, g n < f a n := by
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hd g
  have he : ∃ b, a < b := by
    by_contra! h
    have hle := mk_le_mk_of_subset (show (Set.univ : Set DominatingIndex) ⊆ Iic a
      from fun b _ ↦ h b)
    rw [mk_univ, cardinal_dominatingIndex] at hle
    exact (cardinal_closed_initial_dominatingIndex a).not_ge hle
  obtain ⟨b, hb⟩ := he
  refine ⟨b, ?_⟩
  filter_upwards [ha.filter_mono hl, hf a b hb] with n hg hn'
  exact (hg.trans (le_max_right _ _)).trans_lt hn'

/-- There is a free filter with a cofinal scale of length 𝔡 whose complementary
enumerations escape every eventual bound. -/
theorem exists_escape_scale :
    ∃ (L : Filter ℕ) (f d : DominatingIndex → ℕ → ℕ),
      IsScale L f ∧ IsDominating (range d) ∧ ∀ a, ScaleSets.ComplementEscapes (f a) (d a) := by
  obtain ⟨d, hd⟩ := exists_indexed_dominating
  obtain ⟨L, f, hn, hl, hm, hf, he⟩ := exists_comparison_filter d
  refine ⟨L, f, d, ⟨hn, hl, ?_, ?_, hm, ?_, cofinal_of_comparison hd hl hf⟩, hd, he⟩
  · exact aleph0_lt_dominatingNumber.le.trans cardinal_dominatingIndex.ge
  · exact fun a ↦ (cardinal_initial_dominatingIndex a).trans_eq cardinal_dominatingIndex.symm
  · exact fun a b hab ↦ (hf a b hab).mono fun n h ↦ (le_max_left _ _).trans_lt h

/-- There is a free filter supporting a cofinal scale of length cf(𝔡). -/
theorem exists_scale :
    ∃ (J : Type) (_ : LinearOrder J) (L : Filter ℕ) (f : J → ℕ → ℕ),
      #J = dominatingNumber.ord.cof ∧ Order.cof J = #J ∧ IsScale L f := by
  obtain ⟨L, f, _, h, _, _⟩ := exists_escape_scale
  obtain ⟨J, hj, ht⟩ := Ordinal.exists_ord_cof_eq DominatingIndex
  have hJ : #J = Order.cof DominatingIndex := by
    simpa only [Ordinal.card_type, Cardinal.card_ord] using congrArg Ordinal.card ht
  have hc : #J = dominatingNumber.ord.cof := hJ.trans (Ordinal.cof_toType _)
  refine ⟨J, inferInstance, L, f ∘ Subtype.val, hc,
    (cof_eq_of_isCofinal hj).trans hJ.symm, h.proper, h.free, ?_, ?_,
    fun _ ↦ h.strict _, fun _ _ ↦ h.increasing _ _, ?_⟩
  · rw [hc, Ordinal.aleph0_le_cof_iff, Ordinal.one_lt_cof_iff]
    exact isSuccLimit_ord aleph0_lt_dominatingNumber.le
  · intro i
    exact mk_Iio_lt i (by rw [hJ, ht])
  · intro g
    obtain ⟨b, hb⟩ := h.tail g
    obtain ⟨c, hJc, hbc⟩ := hj b
    exact ⟨⟨c, hJc⟩, hb c hbc⟩

end TopologyByExample.CardinalCharacteristics.FilterScale
