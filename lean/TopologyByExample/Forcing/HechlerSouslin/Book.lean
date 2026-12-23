/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Iterations which mix Hechler forcing with a definable class

Let `Ψ` be a first-order property of relations on `ω₁` which the empty relation does not have.
Under GCH there is a finite support iteration of length `ω₂` in which the iterand at each stage
has property `Ψ` or is a copy of Hechler forcing. Every name which has property `Ψ` at all late
stages is used cofinally often, and so is Hechler forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

namespace FSBook

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- The relation named by `F` has property `Φ` in every generic extension by stage `α`. -/
@[expose] def Always (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (p F : ZFSet.{u})
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (before M hb hbf hα) K), Φ (M.extend _ hK).carrier
    (env (fsEvalRel M.carrier F (genericSet (before M hb hbf hα) K)) (aleph1In M.carrier) p)

private theorem loc_iff {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {φ : ZFFormula}
    (hφ : ∀ T : Set ZFSet.{u}, IsTransitiveClass T →
      ∀ F ∈ T, ∀ G ∈ T, ∀ O ∈ T, ∀ p ∈ T, ∀ R ∈ T,
        (∀ z, z ∈ R ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
          ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) →
        (Realize T φ (env' F G O p) ↔ Φ T (env R O p)))
    {p F α : ZFSet.{u}} (hp : p ∈ M.carrier) (hF : F ∈ fsNicePreorders M.carrier)
    (hα : α ∈ aleph2In M.carrier) :
    Loc M.carrier φ p α (fsIterLe M.carrier book α) ∅ F ↔ Always M hb hbf Φ p F hα :=
  ⟨fun h _ hK ↦ (truth M hb hbf hα hφ hp hF hK).mpr ⟨∅, hK.one_mem, h.2⟩,
    fun h ↦ ⟨hα, of_all_generic M hb hbf hα (trans fsNicePreorders_mem hF) hp
      fun K hK ↦ (truth M hb hbf hα hφ hp hF hK).mp (h K hK)⟩⟩

end FSBook

namespace Hechler

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- The name `F` denotes a copy of Hechler forcing in every generic extension by stage `α`. -/
@[expose] def AlwaysCopy (F : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
    ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
      (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K)) (aleph1In M.carrier) e

private theorem exists_copy (hCH : CHIn M.carrier) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
    ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier R (aleph1In M.carrier) e := by
  have hccc := fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
  have hCH' : CHIn (M.extend _ hK).carrier := by
    have := b3_ch_ccc_powerset_omega_bound M _ hccc aleph1In_mem omega_subset_aleph1In
      (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) (b3_hasInjectionIn_fsDomain_aleph1 hα) hK
    change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
    rwa [h1]
  obtain ⟨R, hR, hRs, h⟩ := exists_isCopy hCH'
  rw [h1] at hRs h
  exact ⟨R, hR, hRs, h⟩

/-- A name for copies of Hechler forcing is admissible, and its values are σ-centred. -/
theorem AlwaysCopy.stageGood {F α : ZFSet.{u}} {hα : α ∈ aleph2In M.carrier}
    (hF : F ∈ fsNicePreorders M.carrier) (hc : AlwaysCopy M hb hbf F hα) :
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

/-- Under GCH, for each first-order property `Ψ` of relations on `ω₁` which fails for the empty
relation, there is an iteration whose iterands have property `Ψ` or are copies of Hechler forcing.
It uses copies of Hechler forcing cofinally often, and also each name which has property `Ψ`
at all late stages. -/
theorem exists_mixed_book (hGCH : GCHIn M.carrier) (hCH : CHIn M.carrier)
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) {p : ZFSet.{u}}
    (hp : p ∈ M.carrier) (h0 : ∀ T O, ¬ Ψ T (FSBook.env ∅ O p)) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        FSBook.Always M hb hbf Ψ p (apply book α) hα ∨
          AlwaysCopy M hb hbf (apply book α) hα) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          FSBook.Always M hb hbf Ψ p F hα) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) ∧
      ∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        AlwaysCopy M hb hbf (apply book α) hα := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  obtain ⟨Φ, hΦ, hspec⟩ := exists_property.{u}
  obtain ⟨φ, hφ⟩ := FSBook.exists_formula hΦ
  obtain ⟨ψ, hψ⟩ := FSBook.exists_formula hΨ
  have hri := isFunction_of_isFunc hrf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hFSM : FS.{u} ∈ M.carrier := FS_mem
  let P₁ (α l F : ZFSet.{u}) := ZFSet.pair α F ∈ raw ∧ FSBook.Loc M.carrier ψ p α l ∅ F
  let P₂ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier φ FS α l ∅ F
  have h₁ : Definable3 M.carrier P₁ :=
    ((Delta0Pred.pair_mem_const trans nonempty hr 0 2).toDefinable.and
      ((FSBook.definable_loc ψ hp 1 2 0 3).spec (empty_mem M.carrier))).of_iff fun _ _ ↦ Iff.rfl
  have h₂ : Definable3 M.carrier P₂ :=
    ((FSBook.definable_loc φ hFSM 1 2 0 3).spec (empty_mem M.carrier)).of_iff fun _ _ ↦ Iff.rfl
  let P (α l F : ZFSet.{u}) :=
    P₁ α l F ∨ (¬ ∃ F' ∈ fsNicePreorders M.carrier, P₁ α l F') ∧ P₂ α l F
  have hP : Definable3 M.carrier P := by
    refine (DefinablePred.or h₁ ((DefinablePred.bex_const trans hNM
      (DefinablePred.reindex h₁ (fun | 0 => 1 | 1 => 2 | _ => 0))).not.and h₂)).of_iff
        fun _ _ ↦ ?_
    simp only [P, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  have hcopy {F α : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier)
      (hα : α ∈ aleph2In M.carrier) (h : P₂ α (fsIterLe M.carrier book α) F) :
      AlwaysCopy M hb hbf F hα := fun K hK ↦
    (hspec _ _ _).mp ((FSBook.loc_iff M hb hbf hφ hFSM hF hα).mp h K hK)
  have hbP (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
      P α (fsIterLe M.carrier book α) (apply book α) := by
    refine hs _ _ _ (hbC α hα) ?_
    by_cases h : ∃ F' ∈ fsNicePreorders M.carrier, P₁ α (fsIterLe M.carrier book α) F'
    · obtain ⟨F, hF, h⟩ := h
      exact ⟨F, hF, .inl h⟩
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc M hφ hFSM hb hbf hα fun K hK ↦ by
        obtain ⟨R, hR, hRs, h⟩ := exists_copy M hb hbf hCH hα hK
        exact ⟨R, hR, hRs, (hspec _ _ _).mpr h⟩
      exact ⟨F, hF, .inr ⟨h, hl⟩⟩
  have hraw {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (h : apply raw α = F) :
      ZFSet.pair α F ∈ raw := h ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
  refine ⟨book, hb, hbf, fun α hα ↦ ?_, fun F hF α₀ hα₀ h ↦ ?_, fun α₀ hα₀ ↦ ?_⟩
  · have hF := apply_mem_codomain hbf hα
    rcases hbP α hα with h | h
    · exact .inl ((FSBook.loc_iff M hb hbf hψ hp hF hα).mp h.2)
    · exact .inr (hcopy hF hα h.2)
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh F hF α₀ hα₀
    have hF' : P₁ α (fsIterLe M.carrier book α) F :=
      ⟨hraw hα hrα, (FSBook.loc_iff M hb hbf hψ hp hF hα).mpr (h α hα hα₀α)⟩
    refine ⟨α, hα, hα₀α, ?_⟩
    rcases hbP α hα with h' | ⟨h', -⟩
    · exact hri.2 _ _ _ h'.1 hF'.1
    · exact (h' ⟨F, hF, hF'⟩).elim
  · have hB : b3FBad M.carrier ∈ fsNicePreorders M.carrier := b3FBad_mem_fsNicePreorders
    obtain ⟨α, hα, hα₀α, hrα⟩ := hrh _ hB α₀ hα₀
    refine ⟨α, hα, hα₀α, ?_⟩
    rcases hbP α hα with h' | h'
    · rw [hri.2 _ _ _ h'.1 (hraw hα hrα)] at h'
      obtain ⟨K, hK⟩ := exists_generic M (FSBook.before M hb hbf hα)
        (FSBook.before M hb hbf hα).one_mem_P
      have := (FSBook.loc_iff M hb hbf hψ hp hB hα).mp h'.2 K hK.1
      have he : fsEvalRel M.carrier (b3FBad M.carrier)
          (genericSet (FSBook.before M hb hbf hα) K) = ∅ := by
        refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
        obtain ⟨hz, t, ht, -⟩ := ZFSet.mem_sep.mp hz
        have hf := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
          (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hB).2
        rw [apply_eq_of_mem (isFunction_of_isFunc hf)
          (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)] at ht
        exact ZFSet.notMem_empty _ ht
      exact (h0 _ _ (he ▸ this)).elim
    · exact hcopy (apply_mem_codomain hbf hα) hα h'.2

end Hechler

end TopologyByExample.Forcing
