/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1713.Special
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# A C-sequence on `ω₁` whose walk tree `T(ρ₁)` is special

`coherentCSequenceWithSpecialWalkTree` proves
`TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory.CoherentCSequenceWithSpecialWalkTree`
(Todorčević, *Walks on ordinals and their characteristics*, Question 2.2.18): there is a
C-sequence on `ω₁` whose maximal-weight function `ρ₁` has a special tree `T(ρ₁)`.

The catalogue statement counts the points of `C β` at or below `α` (`δ ≤ α`), while Todorčević
and Inamdar–Rinot count the points of `C β ∩ α` (`δ < α`). Both versions hold:
`coherentCSequenceWithSpecialWalkTreeStrict` proves the version with the strict count
(`CoherentCSequenceWithSpecialWalkTreeStrict`). The two proofs share the same C-sequence and
the same colouring argument, parametrised by the way of counting.

The construction is the case `µ = ω` of Inamdar–Rinot (arXiv:2410.08757, Lemma 6.5 and
Corollary 6.6), with the specialness argument replaced by a direct coding of nodes.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Order Cardinal

namespace TopologyByExample.SpecialWalk

open OmegaOne Walks

/-- The version of `CoherentCSequenceWithSpecialWalkTree` counting `C β ∩ α` (the points of
`C β` strictly below `α`), as in Todorčević's definition of `ρ₁`. -/
def CoherentCSequenceWithSpecialWalkTreeStrict : Prop :=
  ∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I),
    #I = ℵ₁ ∧ (∀ α : I, #(Iio α) ≤ ℵ₀) ∧
    ∃ (C : I → Set I) (ρ₁ : I → I → ℕ),
      (∀ α : I, C α ⊆ Iio α) ∧
      (∀ α β : I, α ⋖ β → C β = {α}) ∧
      (∀ β : I, (Iio β).Nonempty → (∀ α < β, ∃ γ, α < γ ∧ γ < β) →
        ∃ e : ℕ → I, StrictMono e ∧ range e = C β ∧ ∀ α < β, ∃ n : ℕ, α < e n) ∧
      (∀ α : I, ρ₁ α α = 0) ∧
      (∀ α β : I, α < β →
        ∀ γ : I, γ ∈ C β → α ≤ γ → (∀ δ ∈ C β, α ≤ δ → γ ≤ δ) →
          ∃ k : ℕ, #{δ : I // δ ∈ C β ∧ δ < α} = (k : Cardinal.{0}) ∧
            ρ₁ α β = max k (ρ₁ α γ)) ∧
      ∃ col : (Σ γ : I, Iio γ → ℕ) → ℕ,
        ∀ γ₁ γ₂ δ₁ δ₂ : I, γ₁ < γ₂ → γ₁ ≤ δ₁ → γ₂ ≤ δ₂ →
          (∀ α < γ₁, ρ₁ α δ₁ = ρ₁ α δ₂) →
          col ⟨γ₁, fun α => ρ₁ α.val δ₁⟩ ≠ col ⟨γ₂, fun α => ρ₁ α.val δ₂⟩

theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

theorem mk_Iio_le (α : OmegaOne) : #(Iio α) ≤ ℵ₀ :=
  Cardinal.le_aleph0_iff_set_countable.2 (countable_Iio α)

theorem exists_ladder (β : OmegaOne) (hne : (Iio β).Nonempty)
    (hl : ∀ α < β, ∃ γ, α < γ ∧ γ < β) :
    ∃ e : ℕ → OmegaOne, StrictMono e ∧ range e = C β ∧ ∀ α < β, ∃ n : ℕ, α < e n :=
  ⟨lad β, lad_strictMono β, (C_of_isLim ⟨hne, hl⟩).symm, fun _ h ↦ exists_lt_lad h⟩

theorem rho_step (s : Bool) {α β γ : OmegaOne} (h : α < β) (hγ : γ ∈ C β) (hαγ : α ≤ γ)
    (hmin : ∀ δ ∈ C β, α ≤ δ → γ ≤ δ) :
    rho s C α β = max (cnt s C β α) (rho s C α γ) := by
  rw [rho_of_lt s isLadder_C h, next_eq isLadder_C h hγ hαγ hmin]

/-- **Todorčević's Question 2.2.18, as catalogued.** -/
theorem coherentCSequenceWithSpecialWalkTree :
    OpenProblems.PorterWoodsMonkSetTheory.CoherentCSequenceWithSpecialWalkTree := by
  refine ⟨OmegaOne, inferInstance, inferInstance, mk_omegaOne, mk_Iio_le, C, rho false C,
    C_subset, fun α β h ↦ C_of_covBy h, exists_ladder, rho_self false C, ?_,
    col false, fun γ₁ γ₂ δ₁ δ₂ h12 h1 h2 hagree ↦ col_ne false h12 h1 h2 hagree⟩
  intro α β h γ hγ hαγ hmin
  refine ⟨cnt false C β α, ?_, rho_step false h hγ hαγ hmin⟩
  have hfin : (C β ∩ Iic α).Finite := finite_le isLadder_C h
  simp only [cnt, Bool.false_eq_true, ite_false]
  rw [Set.cast_ncard hfin]
  rfl

/-- **Todorčević's Question 2.2.18, with the strict count.** -/
theorem coherentCSequenceWithSpecialWalkTreeStrict :
    CoherentCSequenceWithSpecialWalkTreeStrict := by
  refine ⟨OmegaOne, inferInstance, inferInstance, mk_omegaOne, mk_Iio_le, C, rho true C,
    C_subset, fun α β h ↦ C_of_covBy h, exists_ladder, rho_self true C, ?_,
    col true, fun γ₁ γ₂ δ₁ δ₂ h12 h1 h2 hagree ↦ col_ne true h12 h1 h2 hagree⟩
  intro α β h γ hγ hαγ hmin
  refine ⟨cnt true C β α, ?_, rho_step true h hγ hαγ hmin⟩
  have hfin : (C β ∩ Iio α).Finite := isLadder_C.finite_lt α β h
  simp only [cnt, ite_true]
  rw [Set.cast_ncard hfin]
  rfl

end TopologyByExample.SpecialWalk
