/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Book
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerQSet.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Iterations with a task at every stage

Let `Θ` be a first-order property of pairs `R, S` of relations on `ω₁`. Suppose that in each stage
of a finite support iteration there is for each relation `S` a relation `R` with this property.
Under GCH there is an iteration of length `ω₂` in which the iterand at each stage has the property
together with a listed relation, and every name for a relation is listed cofinally often.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- An iteration whose iterand at each stage has the property `Θ` together with the relation that a
bookkeeping function lists at this stage. -/
theorem Book.exists_task_book (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {c : ZFSet.{u}}
    (hc : c ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∀ S ∈ (M.extend _ hK).carrier,
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
          Θ (M.extend _ hK).carrier (Avoid.env R S (aleph1In M.carrier) c)) :
    ∃ B : Book M,
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∃ F₀ ∈ fsNicePreorders M.carrier, ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, Θ (M.extend _ hK).carrier
          (Avoid.env (B.rel hβ K) (fsEvalRel M.carrier F₀
            (genericSet (B.poset (B.index_lt hβ)) K)) (aleph1In M.carrier) c)) ∧
      ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B.rel hα K) (fsEvalRel M.carrier F₀
              (genericSet (B.poset (B.index_lt hα)) K)) (aleph1In M.carrier) c) := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  have hri := isFunction_of_isFunc hrf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  let L (α l F₀ F : ZFSet.{u}) := FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α l ∅ F
  let P (α l F : ZFSet.{u}) := ∃ F₀ ∈ fsNicePreorders M.carrier, ZFSet.pair α F₀ ∈ raw ∧ L α l F₀ F
  have hP : Definable3 M.carrier P :=
    (DefinablePred.bex_const trans hNM
      ((Delta0Pred.pair_mem_const trans nonempty hr 1 0).toDefinable.and
        (FSBook.definable_loc_pair (M := M.carrier) θ hc 1 2 3 0))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  let B : Book M := ⟨book, hb, hbf⟩
  have hpM {F₀ : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier) : ZFSet.pair F₀ c ∈ M.carrier :=
    pair_mem (trans hNM hF₀) hc
  have hreal {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hα) K) : Realize (M.extend _ hK).carrier θ
        (FSBook.env' F (genericSet (FSBook.before M hb hbf hα) K) (aleph1In M.carrier)
          (ZFSet.pair F₀ c)) ↔ Θ (M.extend _ hK).carrier (Avoid.env
            (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
            (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K))
              (aleph1In M.carrier) c) := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (FSBook.before M hb hbf hα) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
      fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
    exact hθ _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) F₀
      (hs (trans hNM hF₀)) _ hG _ (hs aleph1In_mem) c (hs hc) (hs (hpM hF₀)) _ (hE hF) _ (hE hF₀)
      (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)
  have hL {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L α (fsIterLe M.carrier book α) F₀ F) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hα) K) :=
    (hreal hF₀ hF hα K hK).mp ((FSBook.loc_iff_realize M hb hbf (hpM hF₀) hF hα).mp h K hK)
  have hraw {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (h : apply raw α = F) :
      ZFSet.pair α F ∈ raw := h ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
  have hbP (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
      L α (fsIterLe M.carrier book α) (apply raw α) (apply book α) := by
    have hF₀ := apply_mem_codomain hrf hα
    obtain ⟨F, hF, hl⟩ := FSBook.exists_loc_of_realize M θ (hpM hF₀) hb hbf hα
      (Q := fun K hK R ↦ Θ (M.extend _ hK).carrier (Avoid.env R
        (fsEvalRel M.carrier (apply raw α) (genericSet (FSBook.before M hb hbf hα) K))
          (aleph1In M.carrier) c)) (fun K hK F hF ↦ hreal hF₀ hF hα K hK) fun K hK ↦ by
        have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
        exact hex B α hα K hK _ (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF₀
          (genericSet_mem_genericExtension _ hK.toIsFilter))
    obtain ⟨F₁, -, hr₁, h⟩ := hs _ _ _ (hbC α hα) ⟨F, hF, _, hF₀, hraw hα rfl, hl⟩
    obtain rfl := hri.2 _ _ _ hr₁ (hraw hα rfl)
    exact h
  refine ⟨B, fun β hβ ↦ ⟨_, apply_mem_codomain hrf hβ, hL (apply_mem_codomain hrf hβ)
    (apply_mem_codomain hbf hβ) hβ (hbP β hβ)⟩, fun F₀ hF₀ γ hγ ↦ ?_⟩
  obtain ⟨α, hα, hγα, hrα⟩ := hrh F₀ hF₀ γ hγ
  exact ⟨α, hα, hγα, hL hF₀ (apply_mem_codomain hbf hα) hα (hrα ▸ hbP α hα)⟩

end TopologyByExample.Forcing
