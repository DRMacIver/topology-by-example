/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.LargePower.Ground
public import TopologyByExample.Forcing.SouslinExtension.Profile
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Models with a large bounding number and a small splitting number

A finite support iteration of Hechler forcing of length `ω₂` over a model of the continuum
hypothesis gives `𝔠 = ℵ₂`, `𝔰 = ℵ₁` and `𝔟 = cov(ℳ) = non(ℳ) = ℵ₂`. The Souslin trees of the ground
model survive. The ground model decides whether `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The iteration of Hechler forcing over a model of the continuum hypothesis. -/
private theorem exists_hechler_extension (M : CTM.{u}) (hCH : CHIn M.carrier) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧ HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreUniformityEqAleph1In (M.extend P hG).carrier ∧
      ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend P hG).carrier T := by
  obtain ⟨b, hb, hbf, hbook⟩ := Hechler.exists_book M hCH
  obtain ⟨A, hA, hs⟩ := Hechler.exists_eventuallySplits hCH
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have e1 : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have e2 : aleph2In N = aleph2In M.carrier := ccc_aleph2In_eq M P hccc hG
  have hbook' (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) :=
    let ⟨h1, h2⟩ := hbook β hβ
    (⟨h1, fun K hK ↦ (h2 K hK).2⟩ : _ ∧ _)
  have hsplit := Hechler.eventuallySplits_iteration M hb hbf hA hs hbook' _ hκ G hG
  rw [← e1] at hsplit
  obtain ⟨hB, hC⟩ := Hechler.not_bounding_and_not_meagreCovering M hb hbf hA hs hbook' hG
  have hnCH : ¬ CHIn N := fun h ↦ hB (chIn_implies_boundingNumberEqAleph1In h)
  have hle : HasInjectionIn N (powersetIn N ZFSet.omega) (aleph2In N) := e2.symm ▸
    b3_ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
      (b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hasInjectionIn_fsDomain_aleph2 hG
  exact ⟨P, G, hG, hccc, hasInjectionIn_fsDomain_aleph2,
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH,
      hle⟩, hsplit.splittingNumberEqAleph1In (hsub hA), hB, hC,
    fun h ↦ hB (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In h),
    fun T hT hTS ↦ fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ _ Gβ hGβ ↦ ((hbook β hβ).choose_spec Gβ hGβ).1) hκ hG hT hTS⟩

/-- There is a model with `𝔠 = 2^ℵ₁ = ℵ₂`, `𝔰 = ℵ₁`, `𝔟 = cov(ℳ) = non(ℳ) = ℵ₂` and two Souslin
trees whose product is ccc. -/
theorem exists_ctm_hechler_souslinPair :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨P, G, hG, hccc, hP, hc, hs, hB, hC, hU, hT⟩ :=
    exists_hechler_extension M (gchIn_implies_chIn hGCH)
  obtain ⟨-, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hP hGCH hG
  exact ⟨M.extend P hG, hN _ (subset_genericExtension _ hG.one_mem) (ccc_aleph1In_eq M P hccc hG)
    (hT W hW hWT), hc, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
      (powersetIn_mem omega_mem) h1 hc.1, hs, hB, hC, hU⟩

/-- There is a model with `𝔠 = ℵ₂ < 2^ℵ₁`, `𝔰 = ℵ₁`, `𝔟 = cov(ℳ) = non(ℳ) = ℵ₂` and a Souslin
tree. -/
theorem exists_ctm_hechler_large_power :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ¬ MeagreUniformityEqAleph1In N.carrier ∧
      ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨P, G, hG, hccc, -, hc, hs, hB, hC, hU, hST⟩ := exists_hechler_extension M hCH
  exact ⟨M.extend P hG, hc,
    not_powerAleph1EqContinuumIn_of_extension M P hG (ccc_alephNatIn_eq M P hccc hG) hc.2 hp,
    hs, hB, hC, hU, ⟨T, subset_genericExtension P hG.one_mem hT, hST T hT hTS⟩⟩

end TopologyByExample.Forcing
