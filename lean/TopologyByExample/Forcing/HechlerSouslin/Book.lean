/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.GenericLSpace.MixedBook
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
  obtain ⟨Φ, hΦ, hspec⟩ := exists_property.{u}
  obtain ⟨B, h1, h2, h3⟩ := Book.exists_mixed M hGCH hΨ hΦ hp FS_mem (fun T ↦ h0 T _)
    fun B α hα K hK ↦ by
      obtain ⟨R, hR, hRs, h⟩ := exists_copy M B.mem B.func hCH hα hK
      exact ⟨R, hR, hRs, (hspec _ _ _).mpr h⟩
  exact ⟨B.f, B.mem, B.func, fun α hα ↦ (h1 α hα).imp_right fun h K hK ↦ (hspec _ _ _).mp (h K hK),
    h2, fun α₀ hα₀ ↦
      let ⟨α, hα, hα₀α, h⟩ := h3 α₀ hα₀
      ⟨α, hα, hα₀α, fun K hK ↦ (hspec _ _ _).mp (h K hK)⟩⟩

end Hechler

end TopologyByExample.Forcing
