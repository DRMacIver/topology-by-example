/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.SplittingCompacta.UniverseModels
import TopologyByExample.Forcing.FiniteHitting.Hechler
import TopologyByExample.Forcing.HechlerIteration.Preserve
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.HechlerSplitting.HechlerOver
import all TopologyByExample.Forcing.TreeNormality.Reals
import TopologyByExample.Forcing.Universe.RealisedHechler

/-!
# Hechler models with splitting reals with supports

The two universe profiles given by the iteration of Hechler forcing, which have `𝔰 = ℵ₁` and
larger `𝔟`, `cov(ℳ)` and `non(ℳ)`, are realised by models which also have `𝔠` splitting reals with
countable supports. The bookkeeping of the iteration is chosen such that countably many conditions
have the same codes at all stages. The same iteration gives small `ω`-hitting
subfamilies. Forcing with a Souslin tree preserves both conclusions and
gives the separation and unpredictability principles and missed Borel guesses.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler CoherentNormality
open TopologyByExample.Forcing.SplittingCompacta

/-- The set of triples of the codes is countable. -/
private theorem isCountableIn_triples {N : Set ZFSet.{u}} [TransitiveModel N] :
    IsCountableIn N Triples.{u} :=
  have h := isCountableIn_finSeqs_omega (M := N)
  isCountableIn_prod (prod_mem natSeqs_mem natSeqs_mem) omega_mem
    (isCountableIn_prod natSeqs_mem natSeqs_mem h h)
    (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)

/-- The iteration of Hechler forcing with prescribed codes over a model of the continuum
hypothesis. -/
private theorem exists_coded_hechler_extension (M : CTM.{u}) (hCH : CHIn M.carrier) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧ HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreUniformityEqAleph1In (M.extend P hG).carrier ∧
      (∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend P hG).carrier T) ∧
      SplittingOver M.carrier (M.extend P hG).carrier ∧ SmallHittingIn (M.extend P hG).carrier := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hT := triples_mem (N := M.carrier)
  have hω1 : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_aleph1In
  -- the codes
  obtain ⟨J, hJ, hJi⟩ := hasInjectionIn_prod_of_bounds h1 (isCardinalIn_alephNatIn 1) hω1 h1 hT
    (hasInjectionIn_of_subset h1 fun _ h ↦ h)
    (hasInjectionIn_trans hT omega_mem h1 isCountableIn_triples
      (hasInjectionIn_of_subset omega_mem hω1))
  obtain ⟨C, hCd⟩ : ∃ C, C = codeMap (aleph1In M.carrier) J := ⟨_, rfl⟩
  have hC : C ∈ M.carrier := hCd ▸ codeMap_mem h1 hJ
  have hCs : C ⊆ ZFSet.prod Triples (aleph1In M.carrier) := hCd ▸ ZFSet.sep_subset
  have hCt (x : ZFSet.{u}) (hx : x ∈ Triples) : ∃ n ∈ aleph1In M.carrier, ZFSet.pair x n ∈ C :=
    hCd ▸ exists_code hJi hx
  have hCf : ZFSet.IsFunc Triples (aleph1In M.carrier) C := by
    refine ⟨hCs, fun x hx ↦ ?_⟩
    obtain ⟨n, -, hn⟩ := hCt x hx
    refine ⟨n, hn, fun n' hn' ↦ ?_⟩
    rw [hCd] at hn hn'
    obtain ⟨-, -, m, -, rfl, h⟩ := mem_codeMap.mp hn
    obtain ⟨-, -, m', -, rfl, h'⟩ := mem_codeMap.mp hn'
    rw [(isFunction_of_isFunc hJi.1).2 _ _ _ h h']
  have hC1 : ran C ⊆ aleph1In M.carrier := fun n hn ↦
    let ⟨_, h⟩ := mem_ran.mp hn
    (ZFSet.pair_mem_prod.mp (hCs h)).2
  have hCc : IsCountableIn M.carrier (ran C) := isCountableIn_of_hasInjectionIn (ran_mem hC) hT
    (hasInjectionIn_ran_of_func hT hC hCf) isCountableIn_triples
  obtain ⟨n₀, hn₀, hn₀C⟩ := hCt (ZFSet.pair (ZFSet.pair (snoc ∅ ∅) ∅) ∅)
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨snoc_mem_finSeqs empty_mem_finSeqs_omega ZFSet.omega_zero, empty_mem_finSeqs_omega⟩,
        ZFSet.omega_zero⟩)
  -- the iteration
  obtain ⟨b, hb, hbf, hbook⟩ := exists_coded_book M hCH hJ hJi
  let B : Book M := ⟨b, hb, hbf⟩
  have hcoded : B.IsCoded C :=
    { mem := hC
      good := fun β hβ ↦ (hbook β hβ).choose
      copy := fun β hβ K hK ↦ by
        obtain ⟨hgood, h⟩ := hbook β hβ
        obtain ⟨-, e, he, hcopy, hcode⟩ := h K hK
        exact ⟨e, he, { hcopy with
          coded := hCd ▸ hcode
          code_sub := hCs
          total_code := hCt
          pre := Book.rel_isPre (B := B) hβ hgood hK }⟩ }
  obtain ⟨A, hA, hs⟩ := exists_eventuallySplits hCH
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have e1 : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have e2 : aleph2In N = aleph2In M.carrier := ccc_aleph2In_eq M P hccc hG
  have hbook' (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) :
      B.Good β ∧ ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hβ)) K),
        ∃ e ∈ (M.extend _ hK).carrier,
          IsCopy (M.extend _ hK).carrier (B.rel hβ K) (aleph1In M.carrier) e :=
    ⟨hcoded.good β hβ, fun K hK ↦
      let ⟨e, he, h⟩ := hcoded.copy β hβ K hK
      ⟨e, he, h.toIsCopy⟩⟩
  have hsplit := eventuallySplits_iteration M hb hbf hA hs hbook' _ hκ G hG
  rw [← e1] at hsplit
  obtain ⟨hB, hCov⟩ := not_bounding_and_not_meagreCovering M hb hbf hA hs hbook' hG
  have hnCH : ¬ CHIn N := fun h ↦ hB (chIn_implies_boundingNumberEqAleph1In h)
  have hle : HasInjectionIn N (powersetIn N ZFSet.omega) (aleph2In N) := e2.symm ▸
    ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
      (hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hasInjectionIn_fsDomain_aleph2 hG
  have hcont : ContinuumEqAleph2In N :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH,
      hle⟩
  exact ⟨P, G, hG, hccc, hasInjectionIn_fsDomain_aleph2, hcont,
    hsplit.splittingNumberEqAleph1In (hsub hA), hB, hCov,
    fun h ↦ hB (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In h),
    fun T hT hTS ↦ fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ _ Gβ hGβ ↦ ((hbook β hβ).choose_spec Gβ hGβ).1) hκ hG hT hTS,
    hcoded.splittingOver hCc hC1 ⟨hn₀, hn₀C⟩ hG hcont,
    FiniteHitting.smallHittingIn_of_coded hcoded hCH hG⟩

namespace UniverseProfile

/-- **The finite support Hechler model with a final Souslin tree.** There
are splitting reals with countable supports, every `ω`-hitting family has a
small `ω`-hitting subfamily, Borel guesses are missed and the separation and
unpredictability principles hold. Both values of `2^ℵ₁ > 𝔠` are possible. -/
theorem realised_hechler_splitting_hitting (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SmallHittingIn N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨P, G, hG, hccc, hP, hc, hs, hB, hC, hU, hT, hS, hH⟩ :=
    exists_coded_hechler_extension M hM.ch
  have hsub := subset_genericExtension P hG.one_mem
  have he := ccc_aleph1In_eq M P hccc hG
  have hp := power_of_ccc hM hccc hP hG hc
  obtain ⟨N, hN, h, hL⟩ := exists_treeExtension_of_pairOver (M.extend P hG)
    (hechler_cell hc hs hB hC hU power hp)
    ((pairCode_of_diamond hM.diamond).pairOver hsub he hT) hsub he hS (by simp) (by simp)
  exact ⟨N, h, hN.continuumEqAleph2In hc, hL, hN.treeStep.smallHittingIn_iff.mpr hH,
    hN.borelGuessesMissedIn, hN.separationPrincipleIn, hN.unpredictabilityPrincipleIn⟩

/-- `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_hechler_splitting :
    ∃ M : CTM.{u}, (withTree false true true true true true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M, h, -, hL, -⟩ := realised_hechler_splitting_hitting.{u} false
  exact ⟨M, h, hL⟩

/-- `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)`, with `2^ℵ₁ > 𝔠`. -/
theorem realised_hechler_power_splitting :
    ∃ M : CTM.{u}, (withTree true true true true true true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M, h, -, hL, -⟩ := realised_hechler_splitting_hitting.{u} true
  exact ⟨M, h, hL⟩

end UniverseProfile

end TopologyByExample.Forcing
