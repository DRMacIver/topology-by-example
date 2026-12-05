/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.k_alpha_closed: the posets K_α are ω_{α+1}-closed

An unnumbered remark after the definition of the posets `K_α`, which refers to Fact 15.24 for the
closure property. The remark has two parts: the successor cardinal `ω_{α+1}` is an infinite successor
cardinal and therefore regular, and so the poset `K_α` is `ω_{α+1}`-closed in the sense of the glossary
notion `Halbeisen.IsKappaClosed`. Both parts are formalized, as two theorems. The regularity is stated for
the specific cardinal `ℵ_{α+1}`, in the glossary notion `Halbeisen.IsRegularCardinal`, and the closure is
stated for `Halbeisen.KPoset α`.

The remark's "and therefore" is read as an inference from regularity. The closure theorem is stated
without a regularity hypothesis: regularity of `ℵ_{α+1}` is a theorem of this formalization, and the proof
of closure uses it. The same holds for the requirement that κ be infinite in `κ`-closed:
`ℵ_{α+1}` is infinite, so no hypothesis is added for it.

Nothing in this item is deferred; both claims are stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.S.k_alpha_closed. For every ordinal `α`, the cardinal `ω_{α+1}` is an infinite
successor cardinal, and so it is regular. -/
theorem aleph_add_one_isRegularCardinal (α : Ordinal.{u}) :
    IsRegularCardinal (Cardinal.aleph (α + 1)) :=
  (isRegularCardinal_iff _).2 (Cardinal.isRegular_aleph_add_one α)

/-- Two defined values of a chain of conditions agree: if `ξ₀` and `ξ` are below `γ` and both
conditions are defined at a point `x`, then they take the same value there. -/
private theorem chain_values_agree {α γ : Ordinal.{u}} (p : Ordinal.{u} → KPoset α)
    (hp : ∀ ξ η : Ordinal.{u}, ξ < γ → η < γ → ξ < η → p ξ ≤ p η)
    (x : (Cardinal.aleph (α + 1)).ord.ToType) (ξ₀ ξ : Ordinal.{u}) (h₀ : ξ₀ < γ) (h : ξ < γ)
    (hx₀ : (p ξ₀).1 x ≠ none) (hx : (p ξ).1 x ≠ none) : (p ξ).1 x = (p ξ₀).1 x := by
  rcases lt_trichotomy ξ ξ₀ with hlt | rfl | hgt
  · exact ((KPoset.le_iff _ _).1 (hp ξ ξ₀ h h₀ hlt) x hx).symm
  · rfl
  · exact (KPoset.le_iff _ _).1 (hp ξ₀ ξ h₀ h hgt) x hx₀

/-- Halbeisen 15.S.k_alpha_closed. For every ordinal `α`, the poset `K_α` is `ω_{α+1}`-closed: every
increasing family of conditions of `K_α` indexed by an ordinal below `ω_{α+1}` has a common upper bound
in `K_α`. -/
theorem kPoset_isKappaClosed (α : Ordinal.{u}) :
    IsKappaClosed (Cardinal.aleph (α + 1)) (KPoset α) := by
  classical
  intro γ hγ p hp
  -- The candidate upper bound: at each point, the value of any condition of the chain defined there.
  obtain ⟨f, hf⟩ : ∃ f : (Cardinal.aleph (α + 1)).ord.ToType →
      Option (Set (Cardinal.aleph α).ord.ToType),
      ∀ x, f x = if h : ∃ ξ, ξ < γ ∧ ((p ξ).1 x).isSome then (p (Classical.choose h)).1 x
        else none :=
    ⟨_, fun _ => rfl⟩
  have hval : ∀ x ξ, ξ < γ → (p ξ).1 x ≠ none → f x = (p ξ).1 x := by
    intro x ξ hξ hx
    have hex : ∃ ξ, ξ < γ ∧ ((p ξ).1 x).isSome := ⟨ξ, hξ, Option.isSome_iff_ne_none.2 hx⟩
    rw [hf x]
    simp only [hex, ↓reduceDIte]
    obtain ⟨h₀, hs₀⟩ := Classical.choose_spec hex
    exact (chain_values_agree p hp x _ ξ h₀ hξ (Option.isSome_iff_ne_none.1 hs₀) hx).symm
  have hdom : ∀ x, (f x).isSome → ∃ ξ, ξ < γ ∧ ((p ξ).1 x).isSome := by
    intro x hx
    by_contra hne
    rw [hf x] at hx
    simp [hne] at hx
  -- The domain of the candidate lies in a union of fewer than `ω_{α+1}` domains.
  have hsub : {x | (f x).isSome} ⊆
      ⋃ i : γ.ToType, {x | ((p (i : Ordinal)).1 x).isSome} := by
    intro x hx
    obtain ⟨ξ, hξ, hs⟩ := hdom x hx
    simp only [Set.mem_iUnion]
    refine ⟨Ordinal.ToType.mk ⟨ξ, hξ⟩, ?_⟩
    have hcoe : ((Ordinal.ToType.mk ⟨ξ, hξ⟩ : γ.ToType) : Ordinal) = ξ := by simp
    rw [hcoe]
    exact hs
  have hι : Cardinal.mk γ.ToType < Cardinal.aleph (α + 1) := by
    rw [Cardinal.mk_toType]
    exact Cardinal.lt_ord.1 hγ
  have hunion : Cardinal.mk (⋃ i : γ.ToType, {x | ((p (i : Ordinal)).1 x).isSome}) <
      Cardinal.aleph (α + 1) :=
    (Cardinal.card_iUnion_lt_iff_forall_of_isRegular (Cardinal.isRegular_aleph_add_one α) hι).2
      fun i => (p (i : Ordinal)).2
  have hcard : Cardinal.mk {ξ // (f ξ).isSome} < Cardinal.aleph (α + 1) :=
    lt_of_le_of_lt (Cardinal.mk_le_mk_of_subset hsub) hunion
  refine ⟨⟨f, hcard⟩, fun ξ hξ => (KPoset.le_iff _ _).2 fun x hx => ?_⟩
  exact hval x ξ hξ hx

end Halbeisen
