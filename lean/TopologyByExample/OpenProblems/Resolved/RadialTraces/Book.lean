/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Property
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerQSet.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Bookkeeping for growth families

This specialization of HechlerQSet.Book uses only one kind of iterand. Interpret
the listed relation as the growth sets and use Dow's forcing over each initial
extension. Every nice relation name is used cofinally often.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel ZFFormula Hechler

variable {M : CTM.{u}}

/-- At this stage use the family named by `F`. -/
@[expose] def AtName (b : Book M) (F : ZFSet.{u}) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ K, ∀ hK : IsGeneric (b.poset (b.index_lt hα)) K,
    Uses (M.extend _ hK).carrier (b.rel hα K) (aleph1In M.carrier)
      (fsEvalRel M.carrier F (genericSet (b.poset (b.index_lt hα)) K))

/-- The iteration handles all names of growth families. -/
theorem schedule (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ b : Book M, Stages b ∧ ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier,
      ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ AtName b F hα := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  obtain ⟨Θ, hΘ, hspec⟩ := property.{u}
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  have hri := isFunction_of_isFunc hrf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hcM : FS.{u} ∈ M.carrier := FS_mem
  let L (α l F₀ F : ZFSet.{u}) := FSBook.Loc M.carrier θ (ZFSet.pair F₀ FS) α l ∅ F
  let P (α l F : ZFSet.{u}) := ∃ F₀ ∈ fsNicePreorders M.carrier,
    ZFSet.pair α F₀ ∈ raw ∧ L α l F₀ F
  have hP : Definable3 M.carrier P :=
    (DefinablePred.bex_const trans hNM
      ((Delta0Pred.pair_mem_const trans nonempty hr 1 0).toDefinable.and
        (FSBook.definable_loc_pair θ hcM 1 2 3 0))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  let b : Book M := ⟨book, hb, hbf⟩
  have hpM {F₀ : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier) :
      ZFSet.pair F₀ FS ∈ M.carrier := pair_mem (trans hNM hF₀) hcM
  have hreal {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hα) K) : Realize (M.extend _ hK).carrier θ
        (FSBook.env' F (genericSet (FSBook.before M hb hbf hα) K) (aleph1In M.carrier)
          (ZFSet.pair F₀ FS)) ↔ Uses (M.extend _ hK).carrier
            (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
            (aleph1In M.carrier)
            (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K)) := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (FSBook.before M hb hbf hα) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
      fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
    rw [hθ _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) F₀
      (hs (trans hNM hF₀)) _ hG _ (hs aleph1In_mem) FS (hs hcM)
      (hs (hpM hF₀)) _ (hE hF) _ (hE hF₀)
      (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)]
    exact hspec _ _ _ _ (hE hF₀) (hs aleph1In_mem)
  have named (α) (hα : α ∈ aleph2In M.carrier) : AtName b (apply raw α) hα := by
    have hF₀ := apply_mem_codomain hrf hα
    have hF := apply_mem_codomain hbf hα
    have hraw := pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
    obtain ⟨F₀, hF₀', hr₀, hl⟩ : P α (fsIterLe M.carrier book α) (apply book α) := by
      refine hs _ _ _ (hbC α hα) ?_
      obtain ⟨F, hF, hl⟩ := FSBook.exists_loc_of_realize M θ (hpM hF₀) hb hbf hα
        (Q := fun K hK R ↦ Uses (M.extend _ hK).carrier R (aleph1In M.carrier)
          (fsEvalRel M.carrier (apply raw α) (genericSet (FSBook.before M hb hbf hα) K)))
        (fun K hK F hF ↦ hreal hF₀ hF hα K hK) fun K hK ↦ by
          have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
          exact exists_uses (b := b) (gchIn_implies_chIn hGCH) hα hK (fsEvalRel_mem_ext
            (N := (M.extend _ hK).carrier) hs hF₀ (genericSet_mem_genericExtension _ hK.toIsFilter))
      exact ⟨F, hF, _, hF₀, hraw, hl⟩
    obtain rfl := hri.2 _ _ _ hr₀ hraw
    exact fun K hK ↦ (hreal hF₀ hF hα K hK).mp
      ((FSBook.loc_iff_realize M hb hbf (hpM hF₀) hF hα).mp hl K hK)
  refine ⟨b, fun α hα ↦ ?_, fun F hF γ hγ ↦ ?_⟩
  · have h (K) (hK : IsGeneric (b.poset (b.index_lt hα)) K) :
        ∃ B, Uses (M.extend _ hK).carrier (b.rel hα K) (aleph1In M.carrier) B :=
      ⟨_, named α hα K hK⟩
    exact ⟨good hα h, h⟩
  · obtain ⟨α, hα, hγα, hrα⟩ := hrh F hF γ hγ
    exact ⟨α, hα, hγα, hrα ▸ named α hα⟩

end TopologyByExample.Forcing.Dow
