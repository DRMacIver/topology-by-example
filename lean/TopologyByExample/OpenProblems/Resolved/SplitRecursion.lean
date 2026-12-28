/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitStep

/-!
# Splitting the points of a sequence in the Cantor set, the recursion

Let `x β`, `β < ω₁`, be distinct points of the Cantor set. Under the continuum hypothesis we find
sets `C β`, each splitting the fibre of `x β` into two points and locally trivial at all other
points with respect to the earlier sets, such that for every sequence of pairs of points the
following holds for all sufficiently large `β`: if the projections of the pairs accumulate at
`(x β, x β)`, then the pairs accumulate at all four pairs of points over `x β`.

This form of a recursion under the continuum hypothesis, in which all countable sets are taken
care of at countable stages, goes back to K. Kunen.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set PiNat Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitCantor

variable {x : OmegaOne → Q}

theorem Triv.congr {C C' : OmegaOne → Set (DPt x)} {J : Set OmegaOne} (h : ∀ β ∈ J, C β = C' β)
    {E : Set (DPt x)} {p : DPt x} (hE : Triv C J E p) : Triv C' J E p := by
  obtain ⟨k, hk⟩ := hE
  refine ⟨k, fun q hq ↦ hk q fun β hβ hp ↦ ?_⟩
  rw [h β hβ]
  exact hq β hβ hp

/-- Every neighbourhood of a point of the Cantor set contains two different points of a dense
set. -/
theorem exists_pair {D : Set Q} (hD : Dense D) (y : Q) (k : ℕ) :
    ∃ d ∈ D, ∃ d' ∈ D, d ≠ d' ∧ d ∈ cylinder y k ∧ d' ∈ cylinder y k := by
  have key (i : Bool) : ∃ d ∈ D, d ∈ cylinder y k ∧ d k = i := by
    obtain ⟨d, hd, hdD⟩ := hD.inter_open_nonempty _
      (isOpen_cylinder (fun _ : ℕ ↦ Bool) (Function.update y k i) (k + 1))
      ⟨_, self_mem_cylinder _ _⟩
    have h := mem_cylinder_iff.1 hd
    refine ⟨d, hdD, mem_cylinder_iff.2 fun m hm ↦ ?_, ?_⟩
    · rw [h m (hm.trans (Nat.lt_succ_self k)), Function.update_of_ne hm.ne]
    · rw [h k (Nat.lt_succ_self k), Function.update_self]
  obtain ⟨d, hd, hdy, h⟩ := key false
  obtain ⟨d', hd', hdy', h'⟩ := key true
  exact ⟨d, hd, d', hd', fun he ↦ by simp [← he, h] at h', hdy, hdy'⟩

/-- There are only continuum many sequences of pairs. -/
theorem exists_index (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ e : (ℕ → DPt x × DPt x) → OmegaOne, Function.Injective e := by
  have h₁ : #OmegaOne = ℵ₁ := (Cardinal.mk_toType _).trans (Ordinal.card_omega 1)
  have hQ : #Q = 𝔠 := by simp [Q]
  have h₂ : #(DPt x) ≤ 𝔠 := by
    refine (mk_subtype_le _).trans ?_
    rw [mk_prod, lift_id, lift_id, hQ]
    exact mul_le_of_le aleph0_le_continuum le_rfl (mk_le_aleph0.trans aleph0_le_continuum)
  have h₃ : #(DPt x × DPt x) ≤ 𝔠 := by
    simp only [mk_prod, lift_id]
    exact mul_le_of_le aleph0_le_continuum h₂ h₂
  have h₄ : #(ℕ → DPt x × DPt x) ≤ #OmegaOne := by
    rw [h₁, ← hCH, ← power_def, mk_nat]
    exact (power_le_power_right h₃).trans continuum_power_aleph0.le
  obtain ⟨e⟩ := h₄
  exact ⟨e, e.injective⟩

/-- **The recursion.** -/
theorem exists_splitting (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) {D : Set Q} (hDc : D.Countable)
    (hD : Dense D) (hxD : ∀ β, x β ∉ D) : ∃ C : OmegaOne → Set (DPt x),
      (∀ β, Splits C (Iio β) β (C β)) ∧
      (∀ β i k, ∃ q : DPt x, base q ∈ D ∧ base q ∈ cylinder (x β) k ∧ (q ∈ C β ↔ i = true)) ∧
      ∀ F : ℕ → DPt x × DPt x, ∃ ξ, ∀ β, ξ ≤ β → Valid β F → Accumulates β (C β) F := by
  classical
  obtain ⟨e, he⟩ := exists_index (x := x) hCH
  -- a sequence of all pairs of different points of `D`
  let pt (d : Q) : DPt x := ⟨(d, false), fun h ↦ by cases h⟩
  obtain ⟨F₀, hF₀⟩ : ∃ F₀ : ℕ → DPt x × DPt x,
      (fun p : Q × Q ↦ (pt p.1, pt p.2)) '' ((D ×ˢ D) ∩ {p | p.1 ≠ p.2}) = range F₀ := by
    refine (((hDc.prod hDc).mono inter_subset_left).image _).exists_eq_range ?_
    obtain ⟨d, hd, d', hd', hne, -⟩ := exists_pair hD (fun _ ↦ false) 0
    exact ⟨_, (d, d'), ⟨⟨hd, hd'⟩, hne⟩, rfl⟩
  have hmem (n) : base (F₀ n).1 ∈ D ∧ base (F₀ n).2 ∈ D ∧ (F₀ n).1 ≠ (F₀ n).2 := by
    obtain ⟨⟨d, d'⟩, ⟨⟨hd, hd'⟩, hne⟩, h⟩ : F₀ n ∈ _ := hF₀ ▸ mem_range_self n
    rw [← h]
    exact ⟨hd, hd', fun h ↦ hne (congrArg base h)⟩
  have hval (α) : Valid α F₀ := by
    refine ⟨fun n ↦ ⟨(hmem n).2.2, fun h ↦ hxD α (h ▸ (hmem n).1), fun h ↦ hxD α (h ▸ (hmem n).2.1),
      fun β h ↦ (hxD β (h ▸ (hmem n).1)).elim⟩, fun k ↦ ?_⟩
    obtain ⟨d, hd, d', hd', hne, h, h'⟩ := exists_pair hD (x α) k
    obtain ⟨n, hn⟩ : (pt d, pt d') ∈ range F₀ := hF₀ ▸ ⟨(d, d'), ⟨⟨hd, hd'⟩, hne⟩, rfl⟩
    exact ⟨n, by rw [hn]; exact ⟨h, h'⟩⟩
  obtain ⟨C, hC⟩ := exists_recursion (S := Set (DPt x))
    (fun α C E ↦ Splits C (Iio α) α E ∧
      ∀ F, F = F₀ ∨ e F ≤ α → Valid α F → Accumulates α E F)
    (fun α C C' E h ⟨h₁, h₂⟩ ↦ ⟨⟨fun p hp ↦ (h₁.1 p hp).congr h, h₁.2⟩, h₂⟩) (by
      intro α C hC
      have hc : {F : ℕ → DPt x × DPt x | (F = F₀ ∨ e F ≤ α) ∧ Valid α F}.Countable := by
        refine Countable.mono ?_ ((((OmegaOne.countable_Iic α).preimage he)).insert F₀)
        rintro F ⟨rfl | h, -⟩
        · exact mem_insert _ _
        · exact mem_insert_of_mem _ h
      obtain ⟨G, hG⟩ := hc.exists_eq_range ⟨F₀, Or.inl rfl, hval α⟩
      have hG' (m) : G m ∈ {F : ℕ → DPt x × DPt x | (F = F₀ ∨ e F ≤ α) ∧ Valid α F} :=
        hG ▸ mem_range_self m
      obtain ⟨E, hE, hEG⟩ := exists_step (fun β hβ ↦ (hC β hβ).1) G fun m ↦ (hG' m).2
      refine ⟨E, hE, fun F hF hv ↦ ?_⟩
      obtain ⟨m, rfl⟩ : F ∈ range G := hG ▸ ⟨hF, hv⟩
      exact hEG m)
  refine ⟨C, fun β ↦ (hC β).1, fun β i k ↦ ?_, fun F ↦ ⟨e F, fun β hβ ↦ (hC β).2 F (Or.inr hβ)⟩⟩
  obtain ⟨n, h, -, h', -⟩ := (hC β).2 F₀ (Or.inl rfl) (hval β) i i k
  exact ⟨_, (hmem n).1, h, h'⟩

end TopologyByExample.OpenProblems.Resolved.SplitCantor
