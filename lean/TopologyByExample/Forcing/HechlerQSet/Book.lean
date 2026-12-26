/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Poset
public import TopologyByExample.Forcing.HechlerSouslin.Book
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerSouslin.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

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
  have hccc := fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
  have hCH' : CHIn (M.extend _ hK).carrier := by
    have := b3_ch_ccc_powerset_omega_bound M _ hccc aleph1In_mem omega_subset_aleph1In
      (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) (b3_hasInjectionIn_fsDomain_aleph1 hα) hK
    change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
    rwa [h1]
  obtain ⟨R, hR, hRs, h⟩ := exists_isCopy hCH' hB hS
  rw [h1] at hRs h
  exact ⟨R, hR, hRs, h⟩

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

/-- Under GCH, for each first-order property `Ψ` of relations on `ω₁` which fails for the empty
relation, there is an iteration whose iterands have property `Ψ`, or are copies of Hechler forcing,
or copies of a poset which avoids the ideal given by `B` and some relation. Each of the three kinds
is used cofinally often: the first for each name which has property `Ψ` at all late stages, and the
last for each nontrivial name which does not. -/
theorem exists_mixed_book (hGCH : GCHIn M.carrier) (hCH : CHIn M.carrier)
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) {p B : ZFSet.{u}}
    (hp : p ∈ M.carrier) (h0 : ∀ T O, ¬ Ψ T (FSBook.env ∅ O p)) (hB : B ∈ M.carrier) :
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
          ¬ FSBook.Always M hb hbf Ψ p F₀ hα ∧ ∃ K, IsGeneric (FSBook.before M hb hbf hα) K ∧
            fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K) ≠ ∅) →
        ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
          AlwaysCopy M hb hbf B F₀ (apply book α) hα := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  obtain ⟨Φ, hΦ, hspec⟩ := Hechler.exists_property.{u}
  obtain ⟨Θ, hΘ, hspecΘ⟩ := exists_property.{u}
  obtain ⟨φ, hφ⟩ := FSBook.exists_formula hΦ
  obtain ⟨ψ, hψ⟩ := FSBook.exists_formula hΨ
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  have hri := isFunction_of_isFunc hrf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hFSM : Hechler.FS.{u} ∈ M.carrier := Hechler.FS_mem
  have hbad : b3FBad M.carrier ∈ fsNicePreorders M.carrier := b3FBad_mem_fsNicePreorders
  let c := ZFSet.pair Hechler.FS B
  have hcM : c ∈ M.carrier := pair_mem hFSM hB
  let L₁ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier ψ p α l ∅ F
  let L₂ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier φ Hechler.FS α l ∅ F
  let L₃ (α l F₀ F : ZFSet.{u}) := FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α l ∅ F
  let P (α l F : ZFSet.{u}) := ∃ F₀ ∈ fsNicePreorders M.carrier, ZFSet.pair α F₀ ∈ raw ∧
    ((L₁ α l F₀ ∧ F = F₀) ∨ (¬ L₁ α l F₀ ∧ ((F₀ = b3FBad M.carrier ∧ L₂ α l F) ∨
      (F₀ ≠ b3FBad M.carrier ∧ L₃ α l F₀ F))))
  have hP : Definable3 M.carrier P := by
    -- the variables are `F₀, α, l, F`
    have h₁ := (FSBook.definable_loc (M := M.carrier) ψ hp 2 3 0 1).spec (empty_mem M.carrier)
    have h₂ := (FSBook.definable_loc (M := M.carrier) φ hFSM 2 3 0 4).spec (empty_mem M.carrier)
    have h₃ := FSBook.definable_loc_pair (M := M.carrier) θ hcM 1 2 3 0
    exact (DefinablePred.bex_const trans hNM
      ((Delta0Pred.pair_mem_const trans nonempty hr 1 0).toDefinable.and
        ((h₁.and (DefinablePred.eq nonempty 3 0)).or (h₁.not.and
          (((DefinablePred.eq_const (trans hNM hbad) 0).and h₂).or
            ((DefinablePred.eq_const (trans hNM hbad) 0).not.and h₃)))))).of_iff
              fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  have h₁ {F α : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) :
      L₁ α (fsIterLe M.carrier book α) F ↔ FSBook.Always M hb hbf Ψ p F hα :=
    FSBook.loc_iff M hb hbf hψ hp hF hα
  have h₂ {F α : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L₂ α (fsIterLe M.carrier book α) F) : Hechler.AlwaysCopy M hb hbf F hα := fun K hK ↦
    (hspec _ _ _).mp ((FSBook.loc_iff M hb hbf hφ hFSM hF hα).mp h K hK)
  have hreal {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hα) K) : Realize (M.extend _ hK).carrier θ
        (FSBook.env' F (genericSet (FSBook.before M hb hbf hα) K) (aleph1In M.carrier)
          (ZFSet.pair F₀ c)) ↔ ∃ e ∈ (M.extend _ hK).carrier,
            IsCopy (small (M.extend _ hK).carrier B
                (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K)))
              (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
              (aleph1In M.carrier) e := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (FSBook.before M hb hbf hα) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
      fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
    rw [hθ _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) F₀
      (hs (trans hNM hF₀)) _ hG _ (hs aleph1In_mem) c (hs hcM)
      (hs (pair_mem (trans hNM hF₀) hcM)) _ (hE hF) _ (hE hF₀)
      (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)]
    exact hspecΘ _ _ _ _ _ (hs hB) (hE hF₀)
  have hpM {F₀ : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier) : ZFSet.pair F₀ c ∈ M.carrier :=
    pair_mem (trans hNM hF₀) hcM
  have h₃ {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L₃ α (fsIterLe M.carrier book α) F₀ F) : AlwaysCopy M hb hbf B F₀ F hα := fun K hK ↦
    (hreal hF₀ hF hα K hK).mp ((FSBook.loc_iff_realize M hb hbf (hpM hF₀) hF hα).mp h K hK)
  have hraw {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (h : apply raw α = F) :
      ZFSet.pair α F ∈ raw := h ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
  have hbP (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
      P α (fsIterLe M.carrier book α) (apply book α) := by
    refine hs _ _ _ (hbC α hα) ?_
    have hF₀ := apply_mem_codomain hrf hα
    by_cases h : L₁ α (fsIterLe M.carrier book α) (apply raw α)
    · exact ⟨_, hF₀, _, hF₀, hraw hα rfl, .inl ⟨h, rfl⟩⟩
    by_cases hbd : apply raw α = b3FBad M.carrier
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc M hφ hFSM hb hbf hα fun K hK ↦ by
        obtain ⟨R, hR, hRs, h⟩ := Hechler.exists_copy M hb hbf hCH hα hK
        exact ⟨R, hR, hRs, (hspec _ _ _).mpr h⟩
      exact ⟨F, hF, _, hF₀, hraw hα rfl, .inr ⟨h, .inl ⟨hbd, hl⟩⟩⟩
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc_of_realize M θ (hpM hF₀) hb hbf hα
        (Q := fun K hK R ↦ ∃ e ∈ (M.extend _ hK).carrier, IsCopy (small (M.extend _ hK).carrier B
          (fsEvalRel M.carrier (apply raw α) (genericSet (FSBook.before M hb hbf hα) K))) R
            (aleph1In M.carrier) e) (fun K hK F hF ↦ hreal hF₀ hF hα K hK) fun K hK ↦ by
          have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
          exact exists_copy M hb hbf hCH hα hK (hs hB) (fsEvalRel_mem_ext
            (N := (M.extend _ hK).carrier) hs hF₀ (genericSet_mem_genericExtension _ hK.toIsFilter))
      exact ⟨F, hF, _, hF₀, hraw hα rfl, .inr ⟨h, .inr ⟨hbd, hl⟩⟩⟩
  have hbe {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u}) :
      fsEvalRel M.carrier (b3FBad M.carrier) (genericSet (FSBook.before M hb hbf hα) K) = ∅ := by
    refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
    obtain ⟨hz, t, ht, -⟩ := ZFSet.mem_sep.mp hz
    have hf := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
      (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hbad).2
    rw [apply_eq_of_mem (isFunction_of_isFunc hf)
      (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)] at ht
    exact ZFSet.notMem_empty _ ht
  refine ⟨book, hb, hbf, fun α hα ↦ ?_, fun F hF α₀ hα₀ h ↦ ?_, fun α₀ hα₀ ↦ ?_,
    fun F₀ hF₀ α₀ hα₀ h ↦ ?_⟩
  · have hF := apply_mem_codomain hbf hα
    obtain ⟨F₀, hF₀, -, ⟨h, he⟩ | ⟨-, ⟨-, h⟩ | ⟨-, h⟩⟩⟩ := hbP α hα
    · exact .inl ((h₁ hF hα).mp (he ▸ h))
    · exact .inr (.inl (h₂ hF hα h))
    · exact .inr (.inr ⟨F₀, hF₀, h₃ hF₀ hF hα h⟩)
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh F hF α₀ hα₀
    obtain ⟨F₀, hF₀, hr₀, h'⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₀ (hraw hα hrα)
    exact ⟨α, hα, hα₀α, (h'.resolve_right fun h' ↦ h'.1 ((h₁ hF hα).mpr (h α hα hα₀α))).2⟩
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh _ hbad α₀ hα₀
    obtain ⟨F₀, hF₀, hr₀, h'⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₀ (hraw hα hrα)
    refine ⟨α, hα, hα₀α, h₂ (apply_mem_codomain hbf hα) hα ?_⟩
    rcases h' with ⟨h', -⟩ | ⟨-, h' | h'⟩
    · obtain ⟨K, hK⟩ := exists_generic M (FSBook.before M hb hbf hα)
        (FSBook.before M hb hbf hα).one_mem_P
      have := (h₁ hbad hα).mp h' K hK.1
      exact (h0 _ _ (hbe hα K ▸ this)).elim
    · exact h'.2
    · exact (h'.1 rfl).elim
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh F₀ hF₀ α₀ hα₀
    obtain ⟨F₁, hF₁, hr₁, h'⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₁ (hraw hα hrα)
    refine ⟨α, hα, hα₀α, h₃ hF₀ (apply_mem_codomain hbf hα) hα ?_⟩
    rcases h' with ⟨h', -⟩ | ⟨-, h' | h'⟩
    · exact ((h α hα hα₀α).1 ((h₁ hF₀ hα).mp h')).elim
    · obtain ⟨K, -, hK⟩ := (h α hα hα₀α).2
      exact (hK (h'.1 ▸ hbe hα K)).elim
    · exact h'.2

end Avoid

end TopologyByExample.Forcing
