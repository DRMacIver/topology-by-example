/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.19: ordinals related by an order-preserving bijection are equal

The item concerns two ordinals `α` and `β`, both members of the class `Ω` of all ordinals, and a bijection
`f : α → β` that preserves the membership order: whenever `γ₁ ∈ γ₂` for members `γ₁, γ₂` of `α`, the image
`f γ₁` is a member of the image `f γ₂`. The conclusion is that `α = β`.

Ordinals are pure sets, so the statement is made on `ZFSet`. Each ordinal is a set satisfying
`ZFSet.IsOrdinal`, and the bijection is a Lean equivalence between the member types `↥α` and `↥β`, as the
glossary convention for bijections between sets prescribes. The order-preservation hypothesis is the one
the book states, in its forward direction only; no hypothesis is added.

The proof follows the book's minimal-counterexample argument, by well-founded induction on the ordinal `α`
(the membership relation on pure sets is well-founded). If an order-preserving bijection maps `α` onto `β`
with `β ∈ α`, then the bijection sends `β` into `β` itself, and its restriction to `β` is an order-preserving
bijection of `β` onto a member of `β`, which the induction hypothesis excludes. Trichotomy of ordinals and the
inverse-direction argument then reduce the theorem to that case.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Auxiliary form of the minimal-counterexample argument: no ordinal `β` that is a member of an ordinal `A`
is order-isomorphic to `A` by an order-preserving bijection. Proved by well-founded induction on `A`. -/
private theorem no_orderPreserving_equiv_of_mem (A : ZFSet.{u}) :
    A.IsOrdinal → ∀ (β : ZFSet.{u}), β.IsOrdinal → ∀ (f : ↥A ≃ ↥β),
      (∀ γ₁ γ₂ : ↥A, γ₁.1 ∈ γ₂.1 → (f γ₁).1 ∈ (f γ₂).1) → β ∈ A → False := by
  refine ZFSet.mem_wf.induction (C := fun A : ZFSet.{u} => A.IsOrdinal → ∀ (β : ZFSet.{u}), β.IsOrdinal →
    ∀ (f : ↥A ≃ ↥β), (∀ γ₁ γ₂ : ↥A, γ₁.1 ∈ γ₂.1 → (f γ₁).1 ∈ (f γ₂).1) → β ∈ A → False) A ?_
  intro A IH hA β hβ f hf hβA
  -- the image `s` of the element `β` of `A` under the bijection
  have hfb : (f ⟨β, hβA⟩).1 ∈ β := (f ⟨β, hβA⟩).2
  have hs : (f ⟨β, hβA⟩).1.IsOrdinal := hβ.mem hfb
  -- elements of `β` are elements of `A`
  have hsub : ∀ x : ↥β, x.1 ∈ A := fun x => hA.mem_trans x.2 hβA
  -- the preimage of a member of the image of `β` lies in `β`
  have key : ∀ y : ↥(f ⟨β, hβA⟩).1, (f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩).1 ∈ β := by
    intro y
    have hfz := f.apply_symm_apply ⟨y.1, hβ.mem_trans y.2 hfb⟩
    have hzA : (f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩).1.IsOrdinal :=
      hA.mem (f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩).2
    rcases hzA.mem_trichotomous hβ with h1 | h1 | h1
    · exact h1
    · exfalso
      have hzb : f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩ = ⟨β, hβA⟩ := Subtype.ext h1
      rw [hzb] at hfz
      have hy : (f ⟨β, hβA⟩).1 = y.1 := congrArg Subtype.val hfz
      have hy' : (f ⟨β, hβA⟩).1 ∈ (f ⟨β, hβA⟩).1 := by
        have h2 := y.2
        rw [← hy] at h2
        exact h2
      exact ZFSet.mem_irrefl _ hy'
    · exfalso
      have h4 := hf ⟨β, hβA⟩ (f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩) h1
      rw [hfz] at h4
      exact ZFSet.mem_asymm h4 y.2
  -- the restriction of `f` to `β`, as a bijection onto the image `s`
  let e : ↥β ≃ ↥(f ⟨β, hβA⟩).1 :=
    { toFun := fun x => ⟨(f ⟨x.1, hsub x⟩).1, hf ⟨x.1, hsub x⟩ ⟨β, hβA⟩ x.2⟩
      invFun := fun y => ⟨(f.symm ⟨y.1, hβ.mem_trans y.2 hfb⟩).1, key y⟩
      left_inv := fun x => by
        have h := congrArg Subtype.val (f.symm_apply_apply ⟨x.1, hsub x⟩)
        exact Subtype.ext h
      right_inv := fun y => by
        have h := congrArg Subtype.val (f.apply_symm_apply ⟨y.1, hβ.mem_trans y.2 hfb⟩)
        exact Subtype.ext h }
  have hge : ∀ γ₁ γ₂ : ↥β, γ₁.1 ∈ γ₂.1 → (e γ₁).1 ∈ (e γ₂).1 :=
    fun γ₁ γ₂ h => hf ⟨γ₁.1, hsub γ₁⟩ ⟨γ₂.1, hsub γ₂⟩ h
  exact IH β hβA hβ (f ⟨β, hβA⟩).1 hs e hge hfb

/-- Halbeisen 3.19. Let `α` and `β` be ordinals and `f : α → β` a bijection that preserves the membership
order (if `γ₁ ∈ γ₂` for members of `α`, then `f γ₁ ∈ f γ₂`). Then `α = β`. -/
theorem eq_of_order_preserving_equiv (α β : ZFSet.{u}) (hα : α.IsOrdinal) (hβ : β.IsOrdinal)
    (f : ↥α ≃ ↥β) (hf : ∀ γ₁ γ₂ : ↥α, γ₁.1 ∈ γ₂.1 → (f γ₁).1 ∈ (f γ₂).1) :
    α = β := by
  rcases hα.mem_trichotomous hβ with h | h | h
  · -- `α ∈ β`: the inverse bijection is order-preserving too, so the auxiliary result applies to `β`
    exfalso
    have hinv : ∀ δ₁ δ₂ : ↥β, δ₁.1 ∈ δ₂.1 → (f.symm δ₁).1 ∈ (f.symm δ₂).1 := by
      intro δ₁ δ₂ h12
      rcases (hα.mem (f.symm δ₁).2).mem_trichotomous (hα.mem (f.symm δ₂).2) with h' | h' | h'
      · exact h'
      · exfalso
        have hxy : f.symm δ₁ = f.symm δ₂ := Subtype.ext h'
        have hδ : δ₁ = δ₂ := by
          have := congrArg f hxy
          rwa [f.apply_symm_apply, f.apply_symm_apply] at this
        subst hδ
        exact ZFSet.mem_irrefl _ h12
      · exfalso
        have h3 := hf (f.symm δ₂) (f.symm δ₁) h'
        rw [f.apply_symm_apply, f.apply_symm_apply] at h3
        exact ZFSet.mem_asymm h12 h3
    exact no_orderPreserving_equiv_of_mem β hβ α hα f.symm hinv h
  · exact h
  · -- `β ∈ α`: the auxiliary result applies to `α` directly
    exfalso
    exact no_orderPreserving_equiv_of_mem α hα β hβ f hf h

end Halbeisen
