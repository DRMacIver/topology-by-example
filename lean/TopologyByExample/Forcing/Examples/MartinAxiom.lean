/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.Iteration.FiniteSupport.LateNames
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
import TopologyByExample.Forcing.Iteration.FiniteSupport.ForcingAxiom

/-!
# A model of Martin's axiom at `ℵ₁`

Suppose that the generalized continuum hypothesis holds in `M`, and iterate posets on `ω₁` with the
countable chain condition with finite supports `ω₂` times such that each name for a poset is used
at arbitrarily late stages. The final model satisfies Martin's axiom at `ℵ₁`. In it `𝔱 > ℵ₁`,
`𝔟 > ℵ₁`, and there is no Souslin tree.

* `fsNicePreorder_support_bound`: the conditions occurring in a name belong to one stage.
* `fsIter_stage_generic_filter`: the filter which is added at a stage.
* `fsIter_satisfies_MA_aleph1`: Martin's axiom in the final model.
* `exists_ctm_martinAxiomAleph1`: a model of Martin's axiom at `ℵ₁`.
* `exists_ctm_not_towerNumberEqAleph1`, `exists_ctm_not_boundingNumberEqAleph1`,
  `exists_ctm_not_existsBinarySouslinTree`, `exists_ctm_not_clubGuessingStar`: the consequences.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A set of at most `ℵ₁` stages is bounded. -/
theorem long_fsFrame : (fsFrame M).Long (aleph1In M) :=
  fun _ hK hi hs ↦ exists_bound_of_hasInjectionIn_aleph1_aleph2 hK hs hi

/-- If `β ⊆ α` and `K' ∩ P_β = K`, then `M[K] ⊆ M[K']`. -/
theorem fsIter_extend_subset {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    (hβSubα : β ⊆ α) {K K' : Set ZFSet.{u}}
    (_hK : IsGeneric (fsIterPoset M book hBookM hBookFunc β hβ) K)
    (_hK' : IsGeneric (fsIterPoset M book hBookM hBookFunc α hα) K')
    (hInter : { p | p ∈ K' ∧ p ∈ fsDomain M β } = K) :
    genericExtension M (fsIterPoset M book hBookM hBookFunc β hβ).P K ⊆
      genericExtension M (fsIterPoset M book hBookM hBookFunc α hα).P K' :=
  (fsFrame M).extend_subset hBookM hBookFunc hα hβ hβSubα _hK _hK' hInter

/-- The conditions which occur in a name belong to one stage. -/
theorem fsNicePreorder_support_bound {F : ZFSet.{u}} (hFN : F ∈ fsNicePreorders M) :
    ∃ α₂ ∈ aleph2In M, ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M),
      ∀ t ∈ apply F z, t ∈ fsDomain M α₂ :=
  (fsFrame M).exists_support_bound aleph1In_mem omega_subset_aleph1In long_fsFrame
    (prod_mem aleph1In_mem aleph1In_mem) (hasInjectionIn_card_prod_self aleph1In_mem
      isCardinalIn_aleph1In omega_subset_aleph1In) hFN

/-- The stage-`α` filter `H := { apply p α | p ∈ G ∧ α ∈ dom p } ∈ M[G]` is a filter on
`(ω₁^M, R_α, ∅)`. -/
theorem fsIter_stage_filter_basic (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
    H ∈ (M.extend P₂ hG).carrier ∧ H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ p ∈ G, restrict p α ∈ Gα) := by
  intro hω2Ins _ _ Gα _ _
  have hαs : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hα := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  obtain ⟨h1, h2, h3, h4, h5, -⟩ := (fsFrame M.carrier).stage_filter (hb := hBookM)
    (hbf := hBookFunc) hα2 hω2Ins hα2 hGood hG
    (fsIter_generic_restrict hBookM hBookFunc hω2Ins hα hαs hG)
  exact ⟨h1, h2, h3, h4, h5, fun p hp ↦
    (fsFrame M.carrier).restrict_mem_res hBookM hBookFunc (hα := hω2Ins) hG hαs hα hp⟩

/-- At any good stage `α ∈ ω₂^M`, the stage-`α` generic filter
`H_α := { apply p α | p ∈ G ∧ α ∈ dom p } ∈ M[G]` is a filter on `fsStagePoset G_α` meeting every
dense subset `D ∈ M[G_α]`. -/
theorem fsIter_stage_generic_filter (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    ∃ H ∈ (M.extend P₂ hG).carrier, H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ D ∈ (M.extend Pα (fsIter_generic_restrict hBookM hBookFunc hω2Ins
          (ZFSet.mem_insert_of_mem _ hα2)
          (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG)).carrier,
        (∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ D, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα) →
        ∃ ξ ∈ H, ξ ∈ D) :=
  ⟨_, (fsFrame M.carrier).stage_filter (hb := hBookM) (hbf := hBookFunc) hα2 (ZFSet.mem_insert _ _)
    hα2 hGood hG _⟩

/-- If the book uses each name at arbitrarily late stages, then the final model satisfies Martin's
axiom at `ℵ₁`. -/
theorem fsIter_satisfies_MA_aleph1 (M : CTM.{u})
    {book : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hBookHit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    MartinAxiomAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier :=
  FSFrame.cccPreorders_martinAxiomAleph1In hBookM aleph2In_mem isOrdinal_aleph2In hBookFunc
    long_fsFrame hBookHit hG

/-- There is a countable transitive model of ZFC which satisfies Martin's axiom at `ℵ₁`. -/
theorem exists_ctm_martinAxiomAleph1 : ∃ M : CTM.{u}, MartinAxiomAleph1In M.carrier := by
  obtain ⟨M, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, _⟩ := exists_generic M P₂ P₂.one_mem_P
  exact ⟨M.extend P₂ hG, fsIter_satisfies_MA_aleph1 M hBookM hBookFunc hBookHit hG⟩

/-- There is a countable transitive model of ZFC with `𝔱 > ℵ₁`. -/
theorem exists_ctm_not_towerNumberEqAleph1 :
    ∃ M : CTM.{u}, ¬ TowerNumberEqAleph1In M.carrier := by
  obtain ⟨M, hMA⟩ := exists_ctm_martinAxiomAleph1.{u}
  exact ⟨M, martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA⟩

/-- There is a countable transitive model of ZFC with `𝔟 > ℵ₁`. -/
theorem exists_ctm_not_boundingNumberEqAleph1 :
    ∃ M : CTM.{u}, ¬ BoundingNumberEqAleph1In M.carrier := by
  obtain ⟨M, hMA⟩ := exists_ctm_martinAxiomAleph1.{u}
  exact ⟨M, martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA⟩

/-- There is a countable transitive model of ZFC without Souslin trees. -/
theorem exists_ctm_not_existsBinarySouslinTree :
    ∃ M : CTM.{u}, ¬ ExistsBinarySouslinTreeIn M.carrier := by
  obtain ⟨M, hMA⟩ := exists_ctm_martinAxiomAleph1.{u}
  exact ⟨M, martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA⟩

/-- The principle `♣*` fails in some countable transitive model of ZFC. -/
theorem exists_ctm_not_clubGuessingStar :
    ∃ M : CTM.{u}, ¬ ClubGuessingStarIn M.carrier := by
  obtain ⟨M, hMA⟩ := exists_ctm_martinAxiomAleph1.{u}
  exact ⟨M, martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA⟩

end TopologyByExample.Forcing
