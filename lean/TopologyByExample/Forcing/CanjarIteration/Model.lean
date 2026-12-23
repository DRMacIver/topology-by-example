/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Cardinals
public import TopologyByExample.Forcing.Universe.Splitting
public import TopologyByExample.Forcing.LargePower.Ground
public import TopologyByExample.Forcing.SouslinExtension.Profile
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.SouslinExtension.Models
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Models with a small bounding number and a large splitting number

A finite support iteration of σ-centred forcing notions of length `ω₂` over a model of the
continuum hypothesis gives `𝔠 = ℵ₂`, `𝔟 = ℵ₁` and `𝔰 = cov(ℳ) = ℵ₂`. The Souslin trees of the
ground model survive. The ground model decides whether `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

/-- The iteration over a model of the continuum hypothesis. -/
private theorem exists_extension (M : CTM.{u}) (hCH : CHIn M.carrier) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧ HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend P hG).carrier T := by
  obtain ⟨B, hB, h0, hinc, hdown, S, hS, hSf, hBS⟩ := exists_family hCH
  obtain ⟨b, hb, hbf, hbook⟩ := exists_book M hCH hB hdown
  have hU := unbounded_iteration M hb hbf hB hinc h0 hbook
  have hstage (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hβ) K) :=
    hbook β hβ K hK (hU β (ZFSet.mem_insert_of_mem _ hβ) K hK)
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have e1 : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have e2 : aleph2In N = aleph2In M.carrier := ccc_aleph2In_eq M P hccc hG
  obtain ⟨hs, hC⟩ := not_splitting_and_not_meagreCovering M hb hbf hstage hG
  have hnCH : ¬ CHIn N := fun h ↦ hC (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
    (chIn_implies_dominatingNumberEqAleph1In h))
  have hle : HasInjectionIn N (powersetIn N ZFSet.omega) (aleph2In N) := e2.symm ▸
    b3_ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
      (b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hasInjectionIn_fsDomain_aleph2 hG
  exact ⟨P, G, hG, hccc, hasInjectionIn_fsDomain_aleph2,
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH,
      hle⟩, boundingNumberEqAleph1In hsub e1 (hU _ hκ G hG) hS hSf hBS, hs, hC,
    fun T hT hTS ↦ fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ _ Gβ hGβ ↦ (stageGood M hb hbf hβ (hstage β hβ)).choose_spec Gβ hGβ) hκ hG hT hTS⟩

/-- There is a model with `𝔠 = 2^ℵ₁ = ℵ₂`, `𝔟 = ℵ₁`, `𝔰 = cov(ℳ) = ℵ₂` and two Souslin trees
whose product is ccc. -/
theorem exists_ctm_canjar_souslinPair :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      ¬ SplittingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨P, G, hG, hccc, hP, hc, hB, hs, hC, hT⟩ :=
    exists_extension M (gchIn_implies_chIn hGCH)
  obtain ⟨-, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hP hGCH hG
  exact ⟨M.extend P hG, hN _ (subset_genericExtension _ hG.one_mem) (ccc_aleph1In_eq M P hccc hG)
    (hT W hW hWT), hc, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
      (powersetIn_mem omega_mem) h1 hc.1, hB, hs, hC⟩

/-- There is a model with `𝔠 = ℵ₂ < 2^ℵ₁`, `𝔟 = ℵ₁`, `𝔰 = cov(ℳ) = ℵ₂` and a Souslin tree. -/
theorem exists_ctm_canjar_large_power :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨P, G, hG, hccc, -, hc, hB, hs, hC, hST⟩ := exists_extension M hCH
  exact ⟨M.extend P hG, hc,
    not_powerAleph1EqContinuumIn_of_extension M P hG (ccc_alephNatIn_eq M P hccc hG) hc.2 hp,
    hB, hs, hC, ⟨T, subset_genericExtension P hG.one_mem hT, hST T hT hTS⟩⟩

end TopologyByExample.Forcing.CanjarIteration
