/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Iteration.FiniteSupport.CohenReals
public import TopologyByExample.Forcing.Sequence.BinaryAll
import TopologyByExample.Forcing.Iteration.FiniteSupport.Bookkeeping
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Martin's axiom at `ℵ₁` with a large continuum

We consider the finite support iterations of ccc posets of length `λ = ℵ_{ω+1}` over a model of the
generalized continuum hypothesis. Since `λ ^ ℵ₁ = λ`, there is a book which uses each name at
arbitrarily late stages. Then the final model satisfies Martin's axiom at `ℵ₁`, and it has at least
`ℵ_{ω+1}` reals, since a name for the poset of finite binary sequences is used at `λ` stages.

* `lmaFrame`: the iterations of ccc posets of length `ℵ_{ω+1}`.
* `lmaIter_satisfies_MA_aleph1`: Martin's axiom at `ℵ₁` in the final model.
* `IsCohenName`: a name for the poset of finite binary sequences, coded by countable ordinals.
* `lmaIter_adds_lambda_reals`: the final model has at least `ℵ_{ω+1}` reals.
* `exists_ctm_ma_aleph1_large_continuum`: a model of Martin's axiom at `ℵ₁` in which the
  continuum is at least `ℵ_ω`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section LargeMAIteration

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The length `ℵ_{ω+1}` of the iteration. -/
def lmaLambda (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  cardSuccIn M (alephOmegaIn M)

theorem lmaLambda_mem : lmaLambda M ∈ M :=
  cardSuccIn_mem alephOmegaIn_mem

theorem isOrdinal_lmaLambda : ZFSet.IsOrdinal (lmaLambda M) :=
  isOrdinal_cardSuccIn alephOmegaIn_mem

theorem isCardinalIn_lmaLambda : IsCardinalIn M (lmaLambda M) :=
  isCardinalIn_cardSuccIn alephOmegaIn_mem

theorem alephOmegaIn_mem_lmaLambda : alephOmegaIn M ∈ lmaLambda M :=
  mem_cardSuccIn_of_isOrdinal alephOmegaIn_mem isOrdinal_alephOmegaIn

theorem omega_subset_lmaLambda : ZFSet.omega.{u} ⊆ lmaLambda M :=
  fun _ hx =>
    isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda
      (alephNatIn_subset_alephOmegaIn 0 hx)

private theorem aleph1In_subset_lmaLambda : aleph1In M ⊆ lmaLambda M := fun _ hx ↦
  isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda
    (alephNatIn_subset_alephOmegaIn 1 hx)

/-- A subset of `ℵ_{ω+1}` of size at most `ℵ_ω` is bounded. -/
private theorem exists_bound_of_hasInjectionIn_alephOmega {S : ZFSet.{u}} (hS : S ∈ M)
    (hSs : S ⊆ lmaLambda M) (h : HasInjectionIn M S (alephOmegaIn M)) :
    ∃ β ∈ lmaLambda M, S ⊆ β :=
  exists_bound_lt_of_regular lmaLambda_mem
    (isRegularCardinalIn_cardSuccIn alephOmegaIn_mem isCardinalIn_alephOmegaIn
      (alephNatIn_subset_alephOmegaIn 0)).1
    (isRegularCardinalIn_cardSuccIn alephOmegaIn_mem isCardinalIn_alephOmegaIn
      (alephNatIn_subset_alephOmegaIn 0)).2 hS hSs ⟨_, alephOmegaIn_mem_lmaLambda, h⟩

/-- An unbounded subset of `ℵ_{ω+1}` has size `ℵ_{ω+1}`. -/
theorem lma_unbounded_inj_lambda {S : ZFSet.{u}} (hSM : S ∈ M) (hSSub : S ⊆ lmaLambda M)
    (hUnb : ∀ α₀ ∈ lmaLambda M, ∃ α ∈ S, α₀ ∈ α) : HasInjectionIn M (lmaLambda M) S :=
  hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hSM alephOmegaIn_mem fun h ↦ by
    obtain ⟨β, hβ, hs⟩ := exists_bound_of_hasInjectionIn_alephOmega hSM hSSub h
    obtain ⟨α, hα, h⟩ := hUnb β hβ
    exact ZFSet.mem_asymm h (hs hα)

/-! ### The iteration -/

/-- The finite support iterations of length `ℵ_{ω+1}` in which the iterands are ccc preorders on
`ω₁`. -/
def lmaFrame (M : Set ZFSet.{u}) [TransitiveModel M] : FSFrame M :=
  .cccPreorders lmaLambda_mem isOrdinal_lmaLambda

/-- The set of nice names for binary relations on `ω₁`. -/
def lmaNicePreorders (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.funsIn M (ZFSet.prod (aleph1In M) (aleph1In M))
    (cntSubsetsIn M (fsDomain M (lmaLambda M)))

theorem lmaNicePreorders_mem : lmaNicePreorders M ∈ M :=
  (lmaFrame M).names_mem

/-- `F` is forced to be a ccc preorder on `ω₁` with largest element `∅`. -/
def LMAStageGood (M : Set ZFSet.{u}) [TransitiveModel M] (α leα F : ZFSet.{u}) : Prop :=
  (lmaFrame M).Good α leα F

/-- The order of the stage `α` of the iteration. -/
def lmaIterLe (M : Set ZFSet.{u}) [TransitiveModel M] (book α : ZFSet.{u}) : ZFSet.{u} :=
  (lmaFrame M).le book α

/-- The stage `α` of the iteration. -/
def lmaIterPoset (M : Set ZFSet.{u}) [TransitiveModel M] (book : ZFSet.{u}) (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (α : ZFSet.{u}) (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) : ForcingPoset M where
  __ := (lmaFrame M).poset book hBookM hBookFunc α hα
  P := fsDomain M α
  le := lmaIterLe M book α

/-! ### Cardinal arithmetic -/

/-- Under `GCHIn M`, `funsIn M ω₁^M (lmaLambda M)` injects into `lmaLambda M`
(`ℵ_{ω+1}^{ℵ₁} = (2^{ℵ_ω})^{ℵ₁} = 2^{ℵ_ω} = ℵ_{ω+1}`). -/
private theorem lma_hasInjectionIn_funsIn_aleph1_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) (lmaLambda M)) (lmaLambda M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hAωM : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hLM : lmaLambda M ∈ M := lmaLambda_mem
  have hPowAωM : TransitiveModel.powersetIn M (alephOmegaIn M) ∈ M :=
    TransitiveModel.powersetIn_mem hAωM
  have hProd1AωM : ZFSet.prod (aleph1In M) (alephOmegaIn M) ∈ M :=
    TransitiveModel.prod_mem hω1M hAωM
  have hPow1AωM : TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (alephOmegaIn M)) ∈ M :=
    TransitiveModel.powersetIn_mem hProd1AωM
  have hF1LM := TransitiveModel.funsIn_mem hω1M hLM
  have hF1PowM := TransitiveModel.funsIn_mem hω1M hPowAωM
  have hLToPow : HasInjectionIn M (lmaLambda M) (TransitiveModel.powersetIn M (alephOmegaIn M)) :=
    hasInjectionIn_cardSuccIn_powersetIn hAωM
  have hStep1 := hasInjectionIn_funsIn_of_codomain hω1M hLM hPowAωM hLToPow
  have hStep2 := hasInjectionIn_funsIn_powersetIn hω1M hAωM
  have hProdInj : HasInjectionIn M (ZFSet.prod (aleph1In M) (alephOmegaIn M)) (alephOmegaIn M) :=
    hasInjectionIn_trans hProd1AωM (TransitiveModel.prod_mem hAωM hAωM) hAωM
      (hasInjectionIn_prod_map hω1M hAωM hAωM hAωM
        (hasInjectionIn_of_subset hω1M (alephNatIn_subset_alephOmegaIn 1))
        (hasInjectionIn_refl hAωM))
      (hasInjectionIn_card_prod_self hAωM isCardinalIn_alephOmegaIn
        (alephNatIn_subset_alephOmegaIn 0))
  have hStep3 := hasInjectionIn_powersetIn_of_hasInjectionIn hProd1AωM hAωM hProdInj
  have hStep4 : HasInjectionIn M (TransitiveModel.powersetIn M (alephOmegaIn M)) (lmaLambda M) :=
    hGCH (alephOmegaIn M) hAωM isCardinalIn_alephOmegaIn (alephNatIn_subset_alephOmegaIn 0)
  exact hasInjectionIn_trans hF1LM hF1PowM hLM hStep1
    (hasInjectionIn_trans hF1PowM hPow1AωM hLM hStep2
      (hasInjectionIn_trans hPow1AωM hPowAωM hLM hStep3 hStep4))

/-- Under `GCHIn M`, `funsIn M ω (lmaLambda M)` injects into `lmaLambda M`. -/
theorem lma_hasInjectionIn_funsIn_omega_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (lmaLambda M)) (lmaLambda M) :=
  hasInjectionIn_trans (TransitiveModel.funsIn_mem TransitiveModel.omega_mem lmaLambda_mem)
    (TransitiveModel.funsIn_mem aleph1In_mem lmaLambda_mem) lmaLambda_mem
    (hasInjectionIn_funsIn_of_domain_inj TransitiveModel.omega_mem aleph1In_mem lmaLambda_mem
      (omega_subset_lmaLambda (zfNat_mem_omega 0))
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In))
    (lma_hasInjectionIn_funsIn_aleph1_of_gch hGCH)

theorem lma_hasInjectionIn_fsDomain :
    HasInjectionIn M (fsDomain M (lmaLambda M)) (lmaLambda M) :=
  hasInjectionIn_finPartialFunsIn lmaLambda_mem aleph1In_mem lmaLambda_mem isCardinalIn_lmaLambda
    omega_subset_lmaLambda (hasInjectionIn_refl lmaLambda_mem)
    (hasInjectionIn_of_subset aleph1In_mem aleph1In_subset_lmaLambda)

/-- **Bookkeeping.** Under the generalized continuum hypothesis, there is a book which uses each
name at arbitrarily late stages. -/
theorem lma_exists_bookkeeping_of_gch (hGCH : GCHIn M) :
    ∃ book ∈ M, ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book ∧
      ∀ F ∈ lmaNicePreorders M, ∀ α₀ ∈ lmaLambda M,
        ∃ α ∈ lmaLambda M, α₀ ∈ α ∧ apply book α = F :=
  FSFrame.cccPreorders_exists_book lmaLambda_mem isOrdinal_lmaLambda isCardinalIn_lmaLambda
    aleph1In_subset_lmaLambda (lma_hasInjectionIn_funsIn_aleph1_of_gch hGCH)

/-- **Bookkeeping for a definable class of iterands.** Under the generalized continuum hypothesis,
there is a book such that every name that is used satisfies `A`, and which uses each name that
satisfies `A` at all late stages. -/
theorem lma_exists_restricted_book (hGCH : GCHIn M)
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hA : Definable3 M fun α l F ↦
      α ∈ lmaLambda M ∧ F ∈ lmaNicePreorders M ∧ A α l F) :
    ∃ book ∈ M, ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book ∧
      (∀ β ∈ lmaLambda M, LMAStageGood M β (lmaIterLe M book β) (apply book β) →
        A β (lmaIterLe M book β) (apply book β)) ∧
      ∀ F ∈ lmaNicePreorders M, ∀ α₀ ∈ lmaLambda M,
        (∀ α ∈ lmaLambda M, α₀ ∈ α → A α (lmaIterLe M book α) F) →
          ∃ α ∈ lmaLambda M, α₀ ∈ α ∧ apply book α = F :=
  FSFrame.cccPreorders_exists_restricted_book lmaLambda_mem isOrdinal_lmaLambda
    isCardinalIn_lmaLambda aleph1In_subset_lmaLambda (lma_hasInjectionIn_funsIn_aleph1_of_gch hGCH)
    hA

/-! ### The final model -/

section Final

variable (M : CTM.{u}) {book : ZFSet.{u}} (hB : book ∈ M.carrier)
  (hF : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)

theorem lmaIter_hasCCC (α : ZFSet.{u})
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier)) :
    HasCCC M.carrier (lmaIterPoset M.carrier book hB hF α hα) :=
  FSFrame.cccPreorders_hasCCC hB lmaLambda_mem isOrdinal_lmaLambda hF α hα

/-- No set of size at most `ℵ₁` is cofinal in the length. -/
theorem long_lmaFrame : (lmaFrame M.carrier).Long (aleph1In M.carrier) := fun _ hK hi hs ↦
  exists_bound_of_hasInjectionIn_alephOmega hK hs (hasInjectionIn_trans hK aleph1In_mem
    alephOmegaIn_mem hi (hasInjectionIn_of_subset aleph1In_mem (alephNatIn_subset_alephOmegaIn 1)))

/-- **Martin's axiom.** If the book uses each name at arbitrarily late stages, then the final model
satisfies Martin's axiom at `ℵ₁`. -/
theorem lmaIter_satisfies_MA_aleph1
    (hHit : ∀ F ∈ lmaNicePreorders M.carrier, ∀ α₀ ∈ lmaLambda M.carrier,
      ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply book α = F) {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    MartinAxiomAleph1In (M.extend (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier :=
  FSFrame.cccPreorders_martinAxiomAleph1In hB lmaLambda_mem isOrdinal_lmaLambda hF (long_lmaFrame M)
    hHit hG

/-- In the iteration with the book `book`, the name `F` is evaluated to the reverse inclusion of the
finite binary sequences, which are enumerated by `dec`. -/
structure IsCohenName (dec F : ZFSet.{u}) : Prop where
  /-- The enumeration belongs to the model. -/
  dec_mem : dec ∈ M.carrier
  /-- The enumeration is a function. -/
  dec_func : ZFSet.IsFunc (aleph1In M.carrier) rndBinSeqs.{u} dec
  /-- The empty sequence is the first one. -/
  dec_empty : apply dec ∅ = ∅
  /-- All finite binary sequences are enumerated. -/
  dec_surj : ∀ s ∈ rndBinSeqs.{u}, ∃ ξ ∈ ZFSet.omega, apply dec ξ = s
  /-- `F` is a nice name. -/
  mem : F ∈ lmaNicePreorders M.carrier
  /-- The value of the name. -/
  eval : ∀ (α : ZFSet.{u}) (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (K : Set ZFSet.{u}), IsGeneric (lmaIterPoset M.carrier book hB hF α hα) K →
      ∀ ξ η : ZFSet.{u}, ZFSet.pair ξ η ∈ fsEvalRel M.carrier F
        (genericSet (lmaIterPoset M.carrier book hB hF α hα) K) ↔
          ξ ∈ aleph1In M.carrier ∧ η ∈ aleph1In M.carrier ∧ apply dec η ⊆ apply dec ξ
  /-- The name is valid at all stages. -/
  good : ∀ α ∈ lmaLambda M.carrier, LMAStageGood M.carrier α (lmaIterLe M.carrier book α) F

/-- There is a name for the poset of finite binary sequences. -/
theorem exists_isCohenName : ∃ dec F, IsCohenName M hB hF dec F := by
  obtain ⟨dec, hD, hDf, hD0, hDs⟩ := exists_enumeration_binSeqs (M := M.carrier)
  obtain ⟨F, hFN, hFe, hFg⟩ := FSFrame.cccPreorders_exists_cohenName hB lmaLambda_mem
    isOrdinal_lmaLambda hF hD hDf hD0
  exact ⟨dec, F, hD, hDf, hD0, hDs, hFN, hFe, hFg⟩

variable {M hB hF}

/-- **There are at least `ℵ_{ω+1}` reals**, if the name for the poset of finite binary sequences is
used at arbitrarily late stages. -/
theorem IsCohenName.lambda_reals {dec F : ZFSet.{u}} (hC : IsCohenName M hB hF dec F)
    (hH : ∀ α₀ ∈ lmaLambda M.carrier, ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let MG := (M.extend (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier
    HasInjectionIn MG (lmaLambda M.carrier) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
  intro MG
  have hs : M.carrier ⊆ MG := subset_genericExtension _ hG.one_mem
  have hL : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  let S := ZFSet.sep (fun α ↦ apply book α = F) (lmaLambda M.carrier)
  have hS : S ∈ M.carrier := by
    have := TransitiveModel.trans lmaNicePreorders_mem hC.mem
    exact TransitiveModel.sep_mem_of_definable (by zfdef) hL
  have hSi : HasInjectionIn M.carrier (lmaLambda M.carrier) S :=
    lma_unbounded_inj_lambda hS ZFSet.sep_subset fun α₀ hα₀ ↦
      let ⟨α, hα, h, he⟩ := hH α₀ hα₀
      ⟨α, ZFSet.mem_sep.mpr ⟨hα, he⟩, h⟩
  exact hasInjectionIn_trans (hs hL) (hs hS)
    (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) (hSi.imp fun _ h ↦ ⟨hs h.1, h.2⟩)
    (FSFrame.cccPreorders_hasInjectionIn_powersetIn_omega hB hL isOrdinal_lmaLambda hF hC.dec_func
      hC.dec_surj hC.eval hC.good hS (fun _ h ↦ ZFSet.mem_sep.mp h) hG)

variable (M hB hF)

/-- If the book uses each name at arbitrarily late stages, then the final model has at least
`ℵ_{ω+1}` reals. -/
theorem lmaIter_adds_lambda_reals
    (hHit : ∀ F ∈ lmaNicePreorders M.carrier, ∀ α₀ ∈ lmaLambda M.carrier,
      ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply book α = F) {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let MG := (M.extend (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier
    HasInjectionIn MG (lmaLambda M.carrier) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) :=
  let ⟨_, F, hC⟩ := exists_isCohenName M hB hF
  hC.lambda_reals (hHit F hC.mem) hG

end Final

end LargeMAIteration

/-! ### The model -/

/-- There is a countable transitive model of Martin's axiom at `ℵ₁` in which the continuum is at
least `ℵ_ω`. In this model, the cardinals `𝔟`, `𝔱`, `𝔰` and `𝔡` are greater than `ℵ₁`, there is no
binary Souslin tree, and club guessing (in the form of `ClubGuessingStarIn`) and diamond fail. -/
theorem exists_ctm_ma_aleph1_large_continuum :
    ∃ M : CTM.{u},
      MartinAxiomAleph1In M.carrier ∧
      ContinuumGtAleph2In M.carrier ∧
      ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ¬ CHIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqAleph1In M.carrier ∧
      ¬ SplittingNumberEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ ClubGuessingStarIn M.carrier ∧
      ¬ DiamondIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ :=
    lma_exists_bookkeeping_of_gch (M := M₀.carrier) hGCH
  let hLIns : lmaLambda M₀.carrier ∈ insert (lmaLambda M₀.carrier) (lmaLambda M₀.carrier) :=
    ZFSet.mem_insert _ _
  let PL := lmaIterPoset M₀.carrier book hBookM hBookFunc (lmaLambda M₀.carrier) hLIns
  have hCCC : HasCCC M₀.carrier PL :=
    lmaIter_hasCCC M₀ hBookM hBookFunc (lmaLambda M₀.carrier) hLIns
  obtain ⟨G, hG, _⟩ := exists_generic M₀ PL PL.one_mem_P
  let MG := (M₀.extend PL hG).carrier
  have hMA : MartinAxiomAleph1In MG :=
    lmaIter_satisfies_MA_aleph1 M₀ hBookM hBookFunc hBookHit hG
  have hLReals : HasInjectionIn MG (lmaLambda M₀.carrier)
      (TransitiveModel.powersetIn MG ZFSet.omega.{u}) :=
    lmaIter_adds_lambda_reals M₀ hBookM hBookFunc hBookHit hG
  have hAωEq : alephOmegaIn MG = alephOmegaIn M₀.carrier := ccc_alephOmegaIn_eq M₀ PL hCCC hG
  have hAωSubL : alephOmegaIn MG ⊆ lmaLambda M₀.carrier := fun x hx =>
    (isOrdinal_lmaLambda (M := M₀.carrier)).isTransitive _
      (alephOmegaIn_mem_lmaLambda (M := M₀.carrier)) (hAωEq ▸ hx)
  have hGeAω : ContinuumGeAlephOmegaIn MG :=
    hasInjectionIn_trans (M := MG) alephOmegaIn_mem
      (subset_genericExtension PL hG.toIsFilter.one_mem lmaLambda_mem)
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (hasInjectionIn_of_subset alephOmegaIn_mem hAωSubL) hLReals
  have hPowGeAω : PowerContinuumGeAlephOmegaIn MG :=
    continuumGeAlephOmegaIn_implies_powerContinuumGeAlephOmegaIn hGeAω
  have hGt2 : ContinuumGtAleph2In MG :=
    continuumGeAlephOmegaIn_implies_continuumGtAleph2In hGeAω
  have hNotC2 : ¬ ContinuumEqAleph2In MG :=
    continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In hGeAω
  have hNotCH : ¬ CHIn MG :=
    continuumGeAlephOmegaIn_implies_not_chIn hGeAω
  have hNotB1 : ¬ BoundingNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 : ¬ TowerNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hNotS1 : ¬ SplittingNumberEqAleph1In MG := fun h =>
    hNotT1 (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In h)
  have hNotD1 : ¬ DominatingNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_dominatingNumberEqAleph1In hMA
  have hNotST : ¬ ExistsBinarySouslinTreeIn MG :=
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotClub : ¬ ClubGuessingStarIn MG :=
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotDiam : ¬ DiamondIn MG := fun h => hNotCH (diamondIn_implies_chIn h)
  exact ⟨M₀.extend PL hG, hMA, hGt2, hGeAω, hPowGeAω, hNotC2, hNotCH, hNotB1, hNotT1, hNotS1,
    hNotD1, hNotST, hNotClub, hNotDiam⟩

end TopologyByExample.Forcing
