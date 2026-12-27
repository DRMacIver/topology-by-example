/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
import Mathlib.Basic.Denumerable
import Mathlib.Tactic.TypeStar

/-!
# Replacing an inverse modulo countable errors by a bijection

Reserve a countably infinite set of correctly matched pairs, then
match the two countably infinite sets of unused elements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample

variable {A B : Type*}

/-- Two functions inverse to each other off countable sets, with uncountable
source, admit a bijection agreeing with the first outside a countable set. -/
theorem equiv_of_countable_errors [Uncountable A] {f : A → B} {g : B → A}
    (ha : {a | g (f a) ≠ a}.Countable) (hb : {b | f (g b) ≠ b}.Countable) :
    ∃ e : A ≃ B, {a | e a ≠ f a}.Countable := by
  classical
  let S := {a | g (f a) = a}
  have hs : S.Infinite := by
    intro h
    apply (not_countable_univ (α := A))
    apply (h.countable.union ha).mono
    exact fun a _ ↦ em (g (f a) = a)
  have hi : InjOn f S := fun a hx _ hy e ↦
    (show g (f a) = a from hx).symm.trans ((congrArg g e).trans hy)
  obtain ⟨U, hu, huc, hui⟩ := hs.exists_subset_countable_infinite
  let V := S \ U
  have hv : Vᶜ.Countable := by
    apply (ha.union huc).mono
    exact fun _ hn ↦ or_iff_not_imp_left.mpr fun h ↦
      by_contra fun he ↦ hn ⟨not_not.mp h, he⟩
  have hv' : Vᶜ.Infinite := hui.mono fun _ h k ↦ k.2 h
  let F (a : V) := f a.val
  have hin : Function.Injective F :=
    fun a b he ↦ Subtype.ext (hi a.property.1 b.property.1 he)
  have hr : (range F)ᶜ.Countable := by
    apply (hb.union (hv.image f)).mono
    intro b hn
    by_cases h : f (g b) = b
    · exact Or.inr ⟨g b, fun hm ↦ hn ⟨⟨g b, hm⟩, h⟩, h⟩
    exact Or.inl h
  have hr' : (range F)ᶜ.Infinite := by
    apply (hui.image (hi.mono hu)).mono
    rintro _ ⟨a, ha, rfl⟩ ⟨b, he⟩
    exact b.property.2 ((hi b.property.1 (hu ha) he).symm ▸ ha)
  have := hr.to_subtype
  have := hr'.to_subtype
  have := hv.to_subtype
  have := hv'.to_subtype
  obtain ⟨e⟩ : Nonempty (↥(Vᶜ) ≃ ↥((range F)ᶜ)) := nonempty_equiv_of_countable
  let p := (Equiv.Set.sumCompl V).symm.trans
    ((Equiv.sumCongr (Equiv.ofInjective F hin) e).trans (Equiv.Set.sumCompl (range F)))
  refine ⟨p, ?_⟩
  apply hv.mono
  intro a h ha
  apply h
  simp only [p, Equiv.trans_apply, Equiv.Set.sumCompl_symm_apply_of_mem ha]
  rfl

end TopologyByExample
