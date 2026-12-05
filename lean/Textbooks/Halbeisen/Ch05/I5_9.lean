/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.9: embedding the countable ordinals into the rationals in (0, 1)

For every ordinal `α` below `ω₁` (the glossary's `omegaOne`, the least uncountable ordinal) there is a set `Q`
of rationals lying in the open interval `(0, 1)` and a bijection `h` from `α` onto `Q` such that, for all
`β, β' < α`, the ordinal `β` is below `β'` exactly when `h β < h β'`. Here membership of ordinals is the order
of Mathlib's `Ordinal.{0}`, and `α` as a set is `Set.Iio α`. The bijection is a total function `Ordinal.{0} → ℚ`
of which only its values on `Set.Iio α` matter, so the statement asks for `Set.BijOn h (Set.Iio α) Q`.

No hypothesis is added and nothing is dropped: the claim holds for every ordinal below `ω₁`, including
`0` (where `Q = ∅`) and the finite ordinals. The proof uses that an ordinal below `ω₁` is countable, and that a
countable linear order embeds order-preservingly into any nontrivial dense linear order, here the rationals in
`(0, 1)`. Taking `Q` to be the image of the embedding and `h` its extension by zero gives the bijection.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- An ordinal below `ω₁` has countably many predecessors. -/
private theorem countable_Iio_of_lt_omegaOne' {α : Ordinal.{0}} (hα : α < omegaOne) :
    (Set.Iio α).Countable := by
  unfold omegaOne at hα
  rw [Cardinal.ord_aleph] at hα
  exact Cardinal.countable_Iio_of_lt_omega_one hα

/-- The rationals strictly between `0` and `1` form a nontrivial dense linear order. -/
private instance nontrivial_Ioo_rat : Nontrivial (Set.Ioo (0 : ℚ) 1) :=
  ⟨⟨⟨1 / 3, by norm_num, by norm_num⟩, ⟨2 / 3, by norm_num, by norm_num⟩, fun h => by
    have := congrArg Subtype.val h
    norm_num at this⟩⟩

/-- Every ordinal below `ω₁` embeds order-preservingly into the rationals in `(0, 1)`. -/
private theorem nonempty_embed_Iio_omegaOne (α : Ordinal.{0}) (hα : α < omegaOne) :
    Nonempty (Set.Iio α ↪o Set.Ioo (0 : ℚ) 1) := by
  have : Countable (Set.Iio α) := (countable_Iio_of_lt_omegaOne' hα).to_subtype
  exact Order.embedding_from_countable_to_dense (Set.Iio α) (Set.Ioo (0 : ℚ) 1)

/-- Halbeisen 5.9. Each ordinal `α` below `ω₁` admits a subset `Q` of the rationals in the open unit
interval, and a function `h` mapping `α` bijectively onto `Q`, which turns the order of `α` into the
order of `ℚ`. -/
theorem exists_rat_set_bijection_lt_omegaOne :
    ∀ α ∈ Set.Iio omegaOne, ∃ (Q : Set ℚ) (h : Ordinal.{0} → ℚ),
      Q ⊆ Set.Ioo (0 : ℚ) 1 ∧ Set.BijOn h (Set.Iio α) Q ∧
        ∀ β ∈ Set.Iio α, ∀ β' ∈ Set.Iio α, β < β' ↔ h β < h β' := by
  intro α hα
  obtain ⟨f⟩ := nonempty_embed_Iio_omegaOne α hα
  classical
  let g : Ordinal.{0} → ℚ := fun x => if hx : x ∈ Set.Iio α then (f ⟨x, hx⟩ : ℚ) else 0
  have hg : ∀ x (hx : x ∈ Set.Iio α), g x = (f ⟨x, hx⟩ : ℚ) := fun x hx => by
    dsimp only [g]
    split_ifs
    rfl
  refine ⟨g '' Set.Iio α, g, ?_, ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    rw [hg x hx]
    exact (f ⟨x, hx⟩).2
  · refine ⟨fun x hx => Set.mem_image_of_mem g hx, ?_, Set.surjOn_image g _⟩
    intro x hx y hy hxy
    rw [hg x hx, hg y hy] at hxy
    have h1 : f ⟨x, hx⟩ = f ⟨y, hy⟩ := Subtype.ext hxy
    exact congrArg Subtype.val (f.injective h1)
  · intro β hβ β' hβ'
    rw [hg β hβ, hg β' hβ']
    exact Subtype.mk_lt_mk.symm.trans (f.lt_iff_lt.symm.trans Subtype.coe_lt_coe.symm)

end Halbeisen
