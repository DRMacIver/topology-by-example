/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.RealPoset
public import TopologyByExample.Forcing.HechlerQSet.Book

/-!
# Iterations with a poset of reals and posets which depend on a listed relation

Under GCH there is a finite support iteration of length `ω₂` which cofinally often uses a given
poset of sets of natural numbers, computed in the model of the stage, and which also uses for each
relation `S` on `ω₁` in the final model the poset which avoids the ideal given by `S` and a sequence
of sets of natural numbers (`exists_real_book`). It may also use each name which has a given
first-order property at all late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula PartitionTight RandomGuess Hechler CreatureQSet

namespace Avoid

variable (Q : RealPoset.{u}) (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- In every generic extension by stage `α` the name `F` denotes a copy of the poset `Q`. -/
@[expose] def AlwaysRealCopy (F : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    Prop :=
  ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
    ∃ e ∈ (M.extend _ hK).carrier, IsRealCopy Q (M.extend _ hK).carrier
      (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K)) (aleph1In M.carrier) e

private theorem exists_real_copy (hCH : CHIn M.carrier) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
    ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      ∃ e ∈ (M.extend _ hK).carrier,
        IsRealCopy Q (M.extend _ hK).carrier R (aleph1In M.carrier) e := by
  obtain ⟨h1, hCH'⟩ := FSBook.stage_ch M hb hbf hCH hα hK
  exact h1 ▸ RealPoset.exists_isRealCopy Q hCH'

/-- Copies of the poset can be used at each stage of an iteration over a model of the continuum
hypothesis. -/
theorem followable_alwaysRealCopy (hCH : CHIn M.carrier) :
    Book.Rule.Followable (M := M) fun B _ F _ hα ↦ AlwaysRealCopy Q M B.mem B.func F hα := by
  obtain ⟨Φ, hΦ, hspec⟩ := Q.exists_property
  refine (Book.followable_has hΦ (pair_mem omega_mem primSet_mem) fun B α hα K hK ↦ ?_).congr
    fun B _ _ F _ α hα ↦ forall₂_congr fun K hK ↦ hspec _ _ _
  obtain ⟨R, hR, hRs, h⟩ := exists_real_copy Q M B.mem B.func hCH hα hK
  exact ⟨R, hR, hRs, (hspec _ _ _).mpr h⟩

/-- A name for copies of the poset is good, and its values are σ-centred. -/
theorem AlwaysRealCopy.stageGood {F α : ZFSet.{u}} {hα : α ∈ aleph2In M.carrier}
    (hF : F ∈ fsNicePreorders M.carrier) (hc : AlwaysRealCopy Q M hb hbf F hα) :
    ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) F,
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
        IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf
          (ZFSet.mem_insert_of_mem _ hα) hF hG.1 hK) := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    obtain ⟨e, he, hc⟩ := hc K hK
    refine ⟨fun ξ hξ ↦ hc.refl hξ, fun ξ hξ ↦ hc.le_zero h0 hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc.trans hξ hη (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf hα' hF hpre hK) := by
    obtain ⟨e, he, hc⟩ := hc K hK
    exact hc.isSigmaCentredIn rfl rfl he
  exact ⟨⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ isSigmaCentredIn_implies_hasCCC _ (hs K hK)⟩, hs⟩

omit hb hbf in
/-- Under GCH, for each first-order property `Ψ` of relations on `ω₁` there is
an iteration whose iterands have property `Ψ`, or are copies of the poset given by `Q`, or copies of
a poset which avoids the ideal given by `B` and some relation. Each of the three kinds is used
cofinally often: the first for each name which has property `Ψ` at all late stages, and the last for
each name which does not have it at any late stage. -/
theorem exists_real_book (hGCH : GCHIn M.carrier) (hCH : CHIn M.carrier)
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) {p B : ZFSet.{u}}
    (hp : p ∈ M.carrier) (hB : B ∈ M.carrier) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        FSBook.Always M hb hbf Ψ p (apply book α) hα ∨
          AlwaysRealCopy Q M hb hbf (apply book α) hα ∨
          ∃ F₀ ∈ fsNicePreorders M.carrier, AlwaysCopy M hb hbf B F₀ (apply book α) hα) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          FSBook.Always M hb hbf Ψ p F hα) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) ∧
      (∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        AlwaysRealCopy Q M hb hbf (apply book α) hα) ∧
      ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          ¬ FSBook.Always M hb hbf Ψ p F₀ hα) →
        ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
          AlwaysCopy M hb hbf B F₀ (apply book α) hα := by
  obtain ⟨B', h1, h2, h3, h4⟩ := Book.exists_keeping_book
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) (Book.isRule_has hΨ hp)
      (followable_alwaysCopy M hCH hB) fun _ : Fin 1 ↦ followable_alwaysRealCopy Q M hCH
  refine ⟨B'.f, B'.mem, B'.func, fun α hα ↦ ?_, h2, h4 0 _ FSBook.empty_nice, h3⟩
  obtain ⟨F₀, hF₀, h | h | ⟨-, h⟩⟩ := h1 α hα
  exacts [.inl h, .inr (.inr ⟨F₀, hF₀, h⟩), .inr (.inl h)]

end Avoid

end TopologyByExample.Forcing
