/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Enum

/-!
# Thinning finite arrays at a regular cardinal

A finite tuple of functions admits a cofinal set on which every coordinate is either constant
or tends to infinity. This also applies to sequences of natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Order

namespace TopologyByExample.TodorcevicPairs

variable {A : Type} [LinearOrder A] {s t : Set A}

/-- A function tends to infinity along the indicated set. -/
def Grows (s : Set A) (f : A → A) : Prop :=
  ∀ a, ∃ b, ∀ x ∈ s, b ≤ x → a < f x

theorem Grows.mono {f : A → A} (h : Grows s f) (ht : t ⊆ s) : Grows t f := by
  intro a
  obtain ⟨b, hb⟩ := h a
  exact ⟨b, fun x hx ↦ hb x (ht hx)⟩

/-- A cofinal subset of a small union concentrates on a single member. -/
theorem concentrate {K : Type} (hs : IsCofinal s) (hk : #K < cof A)
    (P : A → K → Prop) (hP : ∀ a ∈ s, ∃ i, P a i) :
    ∃ i, IsCofinal {a ∈ s | P a i} := by
  apply isCofinal_of_isCofinal_iUnion _ hk
  refine hs.mono fun a ha ↦ ?_
  obtain ⟨i, hi⟩ := hP a ha
  exact mem_iUnion.mpr ⟨i, ha, hi⟩

/-- A countable colouring on a set of uncountable cofinality has a cofinal fibre. -/
theorem stabilize {K : Type} [Countable K] (hc : ℵ₀ < cof A) (hs : IsCofinal s)
    (f : A → K) : ∃ t ⊆ s, IsCofinal t ∧ ∃ c, ∀ a ∈ t, f a = c := by
  obtain ⟨i, hi⟩ := concentrate hs (mk_le_aleph0.trans_lt hc)
    (fun a i ↦ f a = i) (fun a _ ↦ ⟨_, rfl⟩)
  exact ⟨{a ∈ s | f a = i}, fun _ h ↦ h.1, hi, i, fun _ h ↦ h.2⟩

/-- The same principle when only the image of the cofinal set is countable. -/
theorem stabilize_image {K : Type} (hc : ℵ₀ < cof A) (hs : IsCofinal s)
    (f : A → K) (hf : (f '' s).Countable) :
    ∃ t ⊆ s, IsCofinal t ∧ ∃ c, ∀ a ∈ t, f a = c := by
  have := hf.to_subtype
  obtain ⟨i, hi⟩ := concentrate hs (mk_le_aleph0.trans_lt hc)
    (fun a i ↦ f a = (i : ↥(f '' s)).val) (fun a ha ↦ ⟨⟨_, a, ha, rfl⟩, rfl⟩)
  exact ⟨{a ∈ s | f a = i}, fun _ h ↦ h.1, hi, i, fun _ h ↦ h.2⟩

/-- A common strict bound for fewer than cof A values. -/
theorem bound {K : Type} (hk : #K < cof A) (f : K → A) :
    ∃ b, ∀ i, f i < b := by
  obtain ⟨b, hb⟩ := not_isCofinal_iff.mp
    (show ¬ IsCofinal (range f) from fun h ↦ (cof_le h).not_gt (mk_range_le.trans_lt hk))
  exact ⟨b, fun i ↦ hb _ (mem_range_self i)⟩

variable [NoMaxOrder A]

/-- The tail of a cofinal set remains cofinal. -/
theorem tail (hs : IsCofinal s) (a : A) : IsCofinal {x ∈ s | a < x} := by
  intro b
  obtain ⟨c, hc⟩ := exists_gt a
  obtain ⟨x, hx, h⟩ := hs (max b c)
  exact ⟨x, ⟨hx, hc.trans_le (le_max_right _ _ |>.trans h)⟩, le_max_left _ _ |>.trans h⟩

variable [WellFoundedLT A] [IsRegularCardinalOrder A]

/-- If every fibre is bounded then the map tends to infinity. -/
theorem grows_of_no_constant (f : A → A)
    (h : ∀ a, ¬ IsCofinal {x ∈ s | f x = a}) : Grows s f := by
  intro a
  obtain ⟨b, hab⟩ := exists_gt a
  have hb : #(Iio b) < cof A := by
    rw [cof_eq_cardinalMk]
    exact mk_Iio_lt b ord_cardinalMk
  have hn : ¬ IsCofinal {x ∈ s | f x ≤ a} := by
    intro H
    obtain ⟨i, hi⟩ := concentrate H hb (fun x i ↦ f x = i.val)
      fun x hx ↦ ⟨⟨f x, hx.2.trans_lt hab⟩, rfl⟩
    exact h i (by
      apply hi.mono
      exact fun _ hx ↦ ⟨hx.1.1, hx.2⟩)
  obtain ⟨c, hc⟩ := not_isCofinal_iff.mp hn
  exact ⟨c, fun x hx hcx ↦ lt_of_not_ge fun hxa ↦ (hc x ⟨hx, hxa⟩).not_ge hcx⟩

private theorem thin_finset {I : Type} (u : Finset I) (f : I → A → A)
    (hs : IsCofinal s) :
    ∃ t ⊆ s, IsCofinal t ∧ ∀ i ∈ u, (∃ c, ∀ x ∈ t, f i x = c) ∨ Grows t (f i) := by
  classical
  induction u using Finset.induction_on with
  | empty => exact ⟨s, Subset.rfl, hs, by simp⟩
  | @insert i u _ ih =>
    obtain ⟨t, hts, ht, h⟩ := ih
    by_cases hc : ∃ c, IsCofinal {x ∈ t | f i x = c}
    · obtain ⟨c, hc⟩ := hc
      refine ⟨{x ∈ t | f i x = c}, fun _ hx ↦ hts hx.1, hc, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact .inl ⟨c, fun _ hx ↦ hx.2⟩
      rcases h j hj with ⟨d, hd⟩ | h'
      · exact .inl ⟨d, fun x hx ↦ hd x hx.1⟩
      · exact .inr (h'.mono fun _ hx ↦ hx.1)
    · refine ⟨t, hts, ht, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact .inr (grows_of_no_constant _ (not_exists.mp hc))
      · exact h j hj

/-- Simultaneously make each of finitely many coordinates constant or tending to infinity. -/
theorem thin {I : Type} [Finite I] (hs : IsCofinal s) (f : I → A → A) :
    ∃ t ⊆ s, IsCofinal t ∧ ∀ i, (∃ c, ∀ x ∈ t, f i x = c) ∨ Grows t (f i) := by
  let := Fintype.ofFinite I
  obtain ⟨t, hts, ht, h⟩ := thin_finset Finset.univ f hs
  exact ⟨t, hts, ht, fun i ↦ h i (Finset.mem_univ _)⟩

end TopologyByExample.TodorcevicPairs
