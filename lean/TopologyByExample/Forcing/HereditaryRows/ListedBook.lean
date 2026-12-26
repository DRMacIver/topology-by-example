/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Book
public import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerSouslin.Book
import all TopologyByExample.Forcing.HechlerQSet.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Iterations computed from a list of relations

Under the generalised continuum hypothesis there is a list of length `ω₂` of names for relations on
`ω₁` in which each name occurs at arbitrarily late places. Let `Θ` be a first-order property of
pairs of relations on `ω₁`. Suppose that for each relation `S` in each intermediate model there is
a relation `R` such that `Θ` holds for `R` and `S`. Then there is a finite support iteration such
that `Θ` holds at each stage for the relation used by the iteration and the listed relation
(`Book.exists_companions`). The iteration can be chosen so that a name which is forced to denote a
companion of itself at all late stages is used at arbitrarily late stages
(`Book.exists_companions_returning`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

/-- The relation on `ω₁` which the name `F` denotes in the extension by the first `α` stages. -/
@[expose] noncomputable def listed {M : CTM.{u}} (B : Book M) {α : ZFSet.{u}} (hα : B.Index α)
    (F : ZFSet.{u}) (K : Set ZFSet.{u}) : ZFSet.{u} :=
  fsEvalRel M.carrier F (genericSet (B.poset hα) K)

/-- There is a name for the empty relation. -/
theorem exists_listed_empty (M : CTM.{u}) : ∃ F ∈ fsNicePreorders M.carrier,
    ∀ (B : Book M) (α : ZFSet.{u}) (hα : B.Index α) (K : Set ZFSet.{u}), B.listed hα F K = ∅ := by
  have hbad : b3FBad M.carrier ∈ fsNicePreorders M.carrier := b3FBad_mem_fsNicePreorders
  refine ⟨_, hbad, fun B α hα K ↦ (ZFSet.eq_empty _).mpr fun z hz ↦ ?_⟩
  unfold listed fsEvalRel at hz
  obtain ⟨hz, t, ht, -⟩ := ZFSet.mem_sep.mp hz
  have hf := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hbad).2
  rw [apply_eq_of_mem (isFunction_of_isFunc hf)
    (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)] at ht
  exact ZFSet.notMem_empty _ ht

/-- **Iterations which return to suitable names.** If each relation on `ω₁` in each intermediate
model has a companion with the first-order property `Θ`, then there is an iteration such that the
relation used at each stage is a companion of a listed one, and each name for a relation is listed
at arbitrarily late stages. If the relation with the name `F` is a companion of itself at all late
stages, then the name `F` itself is used at arbitrarily late stages. -/
theorem exists_companions_returning (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {c : ZFSet.{u}}
    (hc : c ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∀ S ∈ (M.extend _ hK).carrier,
        S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
          Θ (M.extend _ hK).carrier (Avoid.env R S (aleph1In M.carrier) c)) :
    ∃ B : Book M,
      (∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier,
        (∀ α, ∀ hα : α ∈ aleph2In M.carrier, γ ∈ α → ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B.listed (B.index_lt hα) F K) (B.listed (B.index_lt hα) F K)
              (aleph1In M.carrier) c)) → ∃ α ∈ aleph2In M.carrier, γ ∈ α ∧ apply B.f α = F) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
          (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c)) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c) := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  have hri := isFunction_of_isFunc hrf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  let L (α l F₀ F : ZFSet.{u}) := FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α l ∅ F
  let P (α l F : ZFSet.{u}) := ∃ F₀ ∈ fsNicePreorders M.carrier, ZFSet.pair α F₀ ∈ raw ∧
    L α l F₀ F ∧ (L α l F₀ F₀ → F = F₀)
  have hP : Definable3 M.carrier P :=
    -- the variables are `F₀, α, l, F`
    (DefinablePred.bex_const trans hNM
      ((Delta0Pred.pair_mem_const trans nonempty hr 1 0).toDefinable.and
        ((FSBook.definable_loc_pair (M := M.carrier) θ hc 1 2 3 0).and
          ((FSBook.definable_loc_pair (M := M.carrier) θ hc 1 2 0 0).imp
            (PureDelta0.eq 3 0).toDefinablePred)))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  let B : Book M := ⟨book, hb, hbf⟩
  have hpM {F₀ : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier) : ZFSet.pair F₀ c ∈ M.carrier :=
    pair_mem (trans hNM hF₀) hc
  have hreal {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hα) K) : Realize (M.extend _ hK).carrier θ
        (FSBook.env' F (genericSet (FSBook.before M hb hbf hα) K) (aleph1In M.carrier)
          (ZFSet.pair F₀ c)) ↔ Θ (M.extend _ hK).carrier
            (Avoid.env (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
              (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K))
              (aleph1In M.carrier) c) := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (FSBook.before M hb hbf hα) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
      fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
    exact hθ _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) F₀
      (hs (trans hNM hF₀)) _ hG _ (hs aleph1In_mem) c (hs hc)
      (hs (hpM hF₀)) _ (hE hF) _ (hE hF₀)
      (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)
  have hL {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L α (fsIterLe M.carrier book α) F₀ F) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hα) K) := (hreal hF₀ hF hα K hK).mp
        ((FSBook.loc_iff_realize M hb hbf (hpM hF₀) hF hα).mp h K hK)
  have hraw {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (h : apply raw α = F) :
      ZFSet.pair α F ∈ raw := h ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
  have hbP (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
      P α (fsIterLe M.carrier book α) (apply book α) := by
    refine hs _ _ _ (hbC α hα) ?_
    have hF₀ := apply_mem_codomain hrf hα
    by_cases hself : L α (fsIterLe M.carrier book α) (apply raw α) (apply raw α)
    · exact ⟨_, hF₀, _, hF₀, hraw hα rfl, hself, fun _ ↦ rfl⟩
    obtain ⟨F, hF, hl⟩ := FSBook.exists_loc_of_realize M θ (hpM hF₀) hb hbf hα
      (Q := fun K hK R ↦ Θ (M.extend _ hK).carrier (Avoid.env R
        (fsEvalRel M.carrier (apply raw α) (genericSet (FSBook.before M hb hbf hα) K))
          (aleph1In M.carrier) c)) (fun K hK F hF ↦ hreal hF₀ hF hα K hK) fun K hK ↦
        hex B α hα K hK _ (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier)
          (subset_genericExtension _ hK.one_mem) hF₀
            (genericSet_mem_genericExtension _ hK.toIsFilter)) ZFSet.sep_subset
    exact ⟨F, hF, _, hF₀, hraw hα rfl, hl, fun h ↦ (hself h).elim⟩
  refine ⟨B, fun F hF γ hγ hall ↦ ?_, fun α hα ↦ ?_, fun F hF γ hγ ↦ ?_⟩
  · obtain ⟨α, hα, hγα, hrα⟩ := hrh F hF γ hγ
    obtain ⟨F₀, hF₀, hr₀, -, h⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₀ (hraw hα hrα)
    exact ⟨α, hα, hγα, h ((FSBook.loc_iff_realize M hb hbf (hpM hF₀) hF₀ hα).mpr fun K hK ↦
      (hreal hF₀ hF₀ hα K hK).mpr (hall α hα hγα K hK))⟩
  · obtain ⟨F₀, hF₀, -, h, -⟩ := hbP α hα
    exact ⟨F₀, hF₀, hL hF₀ (apply_mem_codomain hbf hα) hα h⟩
  · obtain ⟨α, hα, hγα, hrα⟩ := hrh F hF γ hγ
    obtain ⟨F₀, hF₀, hr₀, h, -⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₀ (hraw hα hrα)
    exact ⟨α, hα, hγα, hL hF₀ (apply_mem_codomain hbf hα) hα h⟩

/-- **Iterations computed from a list of relations.** If each relation on `ω₁` in each intermediate
model has a companion with the first-order property `Θ`, then there is an iteration such that the
relation used at each stage is a companion of a listed one, and each name for a relation is listed
at arbitrarily late stages. -/
theorem exists_companions (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {c : ZFSet.{u}}
    (hc : c ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∀ S ∈ (M.extend _ hK).carrier,
        S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
          Θ (M.extend _ hK).carrier (Avoid.env R S (aleph1In M.carrier) c)) :
    ∃ B : Book M,
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
          (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c)) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c) :=
  let ⟨B, _, h⟩ := exists_companions_returning M hGCH hΘ hc hex
  ⟨B, h⟩

end TopologyByExample.Forcing.Book
