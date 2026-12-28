/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Book
public import TopologyByExample.Forcing.TowerQSet.Property

/-!
# Iterations with Laver-Prikry posets

Under GCH there is a finite support iteration of length `ω₂` which uses four kinds of iterands:
Hechler forcing, the posets which avoid the ideals given by a sequence `B` and a relation, the
Laver-Prikry posets for a sequence `A`, and the names which have a given first-order property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel ZFFormula Avoid

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- In every generic extension by stage `α` the name `F` denotes a copy of a Laver-Prikry poset. -/
@[expose] def AlwaysPrikry (A F : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
    Prikry (M.extend _ hK).carrier A (fsEvalRel M.carrier F
      (genericSet (FSBook.before M hb hbf hα) K)) (aleph1In M.carrier)

private theorem exists_prikry_stage (hCH : CHIn M.carrier) (A : ZFSet.{u}) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
    ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      Prikry (M.extend _ hK).carrier A R (aleph1In M.carrier) := by
  obtain ⟨h1, hCH'⟩ := FSBook.stage_ch M hb hbf hCH hα hK
  exact h1 ▸ exists_prikry hCH' A

/-- Laver-Prikry posets for `A` can be used at each stage of an iteration over a model of the
continuum hypothesis. -/
theorem followable_alwaysPrikry (hCH : CHIn M.carrier) {A : ZFSet.{u}} (hA : A ∈ M.carrier) :
    Book.Rule.Followable (M := M) fun B _ F _ hα ↦ AlwaysPrikry M B.mem B.func A F hα := by
  obtain ⟨Λ, hΛ, hspec⟩ := Tower.exists_property.{u}
  refine (Book.followable_has hΛ (pair_mem Hechler.FS_mem hA) fun B α hα K hK ↦ ?_).congr
    fun B _ _ F _ α hα ↦ forall₂_congr fun K hK ↦ hspec _ _ _ _
  obtain ⟨R, hR, hRs, h⟩ := exists_prikry_stage M B.mem B.func hCH A hα hK
  exact ⟨R, hR, hRs, (hspec _ _ _ _).mpr h⟩

/-- If the sequence `A` is narrow at the stage, then the ultrafilter is good. -/
theorem AlwaysPrikry.exists_good (hCH : CHIn M.carrier) {A F α : ZFSet.{u}}
    {hα : α ∈ aleph2In M.carrier} (hc : AlwaysPrikry M hb hbf A F hα) (hA : A ∈ M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (FSBook.before M hb hbf hα) K)
    (hN : Narrow (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    ∃ U ∈ (M.extend _ hK).carrier, Good (M.extend _ hK).carrier A (aleph1In M.carrier) U ∧
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (dual (M.extend _ hK).carrier U)
        (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
        (aleph1In M.carrier) e := by
  obtain ⟨h1, hCH'⟩ := FSBook.stage_ch M hb hbf hCH hα hK
  obtain ⟨U, hU, -, -, hg, e, he, h⟩ := hc K hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  exact ⟨U, hU, hg (h1 ▸ Tower.exists_good hCH' (hsub hA) (h1.symm ▸ hN)), e, he, h⟩

/-- A name for copies of the poset is good, and its values are σ-centred. -/
theorem AlwaysPrikry.stageGood {A F α : ZFSet.{u}} {hα : α ∈ aleph2In M.carrier}
    (hF : F ∈ fsNicePreorders M.carrier) (hc : AlwaysPrikry M hb hbf A F hα) :
    ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) F,
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
        IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf
          (ZFSet.mem_insert_of_mem _ hα) hF hG.1 hK) := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F :=
    (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ (hc K hK).preorder ZFSet.sep_subset
  have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf hα' hF hpre hK) :=
    (hc K hK).isSigmaCentredIn rfl rfl
  exact ⟨⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ isSigmaCentredIn_implies_hasCCC _ (hs K hK)⟩, hs⟩

/-- Under GCH, for each first-order property `Ψ` of relations on `ω₁` there is
an iteration whose iterands have property `Ψ`, or are copies of Hechler forcing, or of a poset which
avoids the ideal given by `B` and some relation, or of a Laver-Prikry poset for `A`. Each of the
four kinds is used cofinally often: the first for each name which has property `Ψ` at all late
stages, and the third for each name which does not have it at any late stage. -/
theorem exists_tower_book (hGCH : GCHIn M.carrier) (hCH : CHIn M.carrier)
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) {p A B : ZFSet.{u}}
    (hp : p ∈ M.carrier) (hA : A ∈ M.carrier) (hB : B ∈ M.carrier) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        FSBook.Always M hb hbf Ψ p (apply book α) hα ∨
          Hechler.AlwaysCopy M hb hbf (apply book α) hα ∨
          (∃ F₀ ∈ fsNicePreorders M.carrier, Avoid.AlwaysCopy M hb hbf B F₀ (apply book α) hα) ∨
          AlwaysPrikry M hb hbf A (apply book α) hα) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          FSBook.Always M hb hbf Ψ p F hα) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) ∧
      (∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        Hechler.AlwaysCopy M hb hbf (apply book α) hα) ∧
      (∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        AlwaysPrikry M hb hbf A (apply book α) hα) ∧
      ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          ¬ FSBook.Always M hb hbf Ψ p F₀ hα) →
        ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
          Avoid.AlwaysCopy M hb hbf B F₀ (apply book α) hα := by
  obtain ⟨B', h1, h2, h3, h4⟩ := Book.exists_keeping_book
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) (Book.isRule_has hΨ hp)
    (followable_alwaysCopy M hCH hB)
    (L := ![fun B' _ F _ hα ↦ Hechler.AlwaysCopy M B'.mem B'.func F hα,
      fun B' _ F _ hα ↦ AlwaysPrikry M B'.mem B'.func A F hα])
    (Fin.forall_fin_two.mpr ⟨Hechler.followable_alwaysCopy M hCH, followable_alwaysPrikry M hCH hA⟩)
  refine ⟨B'.f, B'.mem, B'.func, fun α hα ↦ ?_, h2, h4 0 _ FSBook.empty_nice,
    h4 1 _ FSBook.empty_nice, h3⟩
  obtain ⟨F₀, hF₀, h | h | h⟩ := h1 α hα
  · exact .inl h
  · exact .inr (.inr (.inl ⟨F₀, hF₀, h⟩))
  · exact .inr ((Fin.exists_fin_two.mp h).imp_right .inr)

end TopologyByExample.Forcing.Tower
