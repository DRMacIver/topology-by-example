/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Poset
public import TopologyByExample.Forcing.HechlerSouslin.Book

/-!
# Iterations whose iterands depend on a listed relation

Let `B` be a sequence of sets of natural numbers. For each relation `S` on `ω₁` there is a poset
which avoids the ideal given by `B` and `S`. Under GCH there is a finite support iteration of length
`ω₂` which uses the poset for each relation `S` in the final model, computed in the model of the
stage at which it is used. The iteration also uses Hechler forcing cofinally often, and each name
which has a given first-order property at all late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

namespace Avoid

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- In every generic extension by stage `α` the name `F` denotes a copy of the poset which avoids
the ideal given by `B` and the relation named by `F₀`. -/
@[expose] def AlwaysCopy (B F₀ F : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    Prop :=
  ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
    ∃ e ∈ (M.extend _ hK).carrier, IsCopy (small (M.extend _ hK).carrier B
        (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K)))
      (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K)) (aleph1In M.carrier) e

private theorem exists_copy (hCH : CHIn M.carrier) {B S α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (FSBook.before M hb hbf hα) K) (hB : B ∈ (M.extend _ hK).carrier)
    (hS : S ∈ (M.extend _ hK).carrier) :
    ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      ∃ e ∈ (M.extend _ hK).carrier,
        IsCopy (small (M.extend _ hK).carrier B S) R (aleph1In M.carrier) e := by
  obtain ⟨h1, hCH'⟩ := FSBook.stage_ch M hb hbf hCH hα hK
  exact h1 ▸ exists_isCopy hCH' hB hS

/-- Copies of the posets which avoid the ideals given by `B` and the listed relations can be used
at each stage of an iteration over a model of the continuum hypothesis. -/
theorem followable_alwaysCopy (hCH : CHIn M.carrier) {B : ZFSet.{u}} (hB : B ∈ M.carrier) :
    Book.Rule.Followable (M := M) fun B' F₀ F _ hα ↦ AlwaysCopy M B'.mem B'.func B F₀ F hα := by
  obtain ⟨Θ, hΘ, hspec⟩ := exists_property.{u}
  have hs {P : ForcingPoset M.carrier} {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
      B ∈ (M.extend P hK).carrier := subset_genericExtension _ hK.one_mem hB
  refine (Book.followable_companion hΘ (pair_mem Hechler.FS_mem hB) fun B' α hα K hK S hS _ ↦
    ?_).congr fun B' F₀ hF₀ F _ α hα ↦ forall₂_congr fun K hK ↦
      hspec _ _ _ _ _ (hs hK) (B'.listed_mem _ hF₀ hK)
  obtain ⟨R, hR, hRs, h⟩ := exists_copy M B'.mem B'.func hCH hα hK (hs hK) hS
  exact ⟨R, hR, hRs, (hspec _ _ _ _ _ (hs hK) hS).mpr h⟩

/-- A name for copies of the poset is good, and its values are σ-centred. -/
theorem AlwaysCopy.stageGood {B F₀ F α : ZFSet.{u}} {hα : α ∈ aleph2In M.carrier}
    (hB : B ∈ M.carrier) (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) (hc : AlwaysCopy M hb hbf B F₀ F hα) :
    ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) F,
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
        IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf
          (ZFSet.mem_insert_of_mem _ hα) hF hG.1 hK) := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    obtain ⟨e, he, hc⟩ := hc K hK
    refine ⟨fun ξ hξ ↦ hc.refl hξ, fun ξ hξ ↦ hc.le_zero hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc.trans hξ hη (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf hα' hF hpre hK) := by
    obtain ⟨e, he, hc⟩ := hc K hK
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact hc.isSigmaCentredIn (hsub hB) (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
      (genericSet_mem_genericExtension _ hK.toIsFilter)) rfl rfl he
  exact ⟨⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ isSigmaCentredIn_implies_hasCCC _ (hs K hK)⟩, hs⟩

/-- Under GCH, for each first-order property `Ψ` of relations on `ω₁` there is
an iteration whose iterands have property `Ψ`, or are copies of Hechler forcing, or copies of a
poset which avoids the ideal given by `B` and some relation. Each of the three kinds is used
cofinally often: the first for each name which has property `Ψ` at all late stages, and the last for
each name which does not have it at any late stage. -/
theorem exists_mixed_book (hGCH : GCHIn M.carrier) (hCH : CHIn M.carrier)
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) {p B : ZFSet.{u}}
    (hp : p ∈ M.carrier) (hB : B ∈ M.carrier) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        FSBook.Always M hb hbf Ψ p (apply book α) hα ∨
          Hechler.AlwaysCopy M hb hbf (apply book α) hα ∨
          ∃ F₀ ∈ fsNicePreorders M.carrier, AlwaysCopy M hb hbf B F₀ (apply book α) hα) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          FSBook.Always M hb hbf Ψ p F hα) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) ∧
      (∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        Hechler.AlwaysCopy M hb hbf (apply book α) hα) ∧
      ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          ¬ FSBook.Always M hb hbf Ψ p F₀ hα) →
        ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
          AlwaysCopy M hb hbf B F₀ (apply book α) hα := by
  obtain ⟨B', h1, h2, h3, h4⟩ := Book.exists_keeping_book
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) (Book.isRule_has hΨ hp)
      (followable_alwaysCopy M hCH hB) fun _ : Fin 1 ↦ Hechler.followable_alwaysCopy M hCH
  refine ⟨B'.f, B'.mem, B'.func, fun α hα ↦ ?_, h2, h4 0 _ FSBook.empty_nice, h3⟩
  obtain ⟨F₀, hF₀, h | h | ⟨-, h⟩⟩ := h1 α hα
  exacts [.inl h, .inr (.inr ⟨F₀, hF₀, h⟩), .inr (.inl h)]

end Avoid

end TopologyByExample.Forcing
