/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Axiom
public import TopologyByExample.Forcing.RandomSouslin.Models
import all TopologyByExample.Forcing.RandomSouslin.Models
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.RandomSouslin.StrongLimit
import TopologyByExample.Forcing.RandomExtension.Splitting
import TopologyByExample.Forcing.Examples.ModelProfiles

/-!
# Random reals over a model with a small bounding number

The ground model satisfies Martin's axiom for the ccc posets of size `ℵ₁` which keep a family of
`ℵ₁` functions unbounded. In it `𝔟 = ℵ₁`, and `𝔡 = cov(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`. After adding `ℵ₂`
random reals, `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡 = non(ℳ) = 𝔠 = ℵ₂`, and there are neither Souslin
trees nor uncountable `Q`-sets. Adding `κ` random reals, for a suitable cardinal `κ` of cofinality
`ω₁`, gives in addition `2^ℵ₁ > 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. The uniform forcing formulation was added by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration

/-- Uniform ground for the random extension with a small bounding number. -/
theorem forcing_keepingProfile (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ P : ForcingPoset M.carrier, ∀ G (hG : IsGeneric P G), let N := M.extend P hG
      (∃ B ∈ N.carrier, Increasing (aleph1In N.carrier) B ∧
        Unbounded N.carrier (aleph1In N.carrier) B ∧ KeepingMartinAxiomIn N.carrier B) ∧
      BoundingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ HasInjectionIn N.carrier
        (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier) := by
  obtain ⟨B, hB, h0, hinc, -, S, hS, hSf, hBS⟩ := exists_family (gchIn_implies_chIn hGCH)
  obtain ⟨P, hccc, hP, h⟩ := forcing_keepingMartinAxiom M
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) hB hinc h0
  refine ⟨P, fun G hG ↦ ?_⟩
  obtain ⟨hu, hMA⟩ := h G hG
  let N := M.extend P hG
  have hsub : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have e1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hBN : B ∈ N.carrier := hsub hB
  have hinc' : Increasing (aleph1In N.carrier) B := e1.symm ▸ hinc
  have hu' : Unbounded N.carrier (aleph1In N.carrier) B := e1.symm ▸ hu
  have hC : ¬ MeagreCoveringEqAleph1In N.carrier :=
    not_meagreCoveringEqAleph1In_of_countable_forcing fun Q hQ D hD hDi hDd ↦ by
      have hQc : HasCCC N.carrier Q := fun A hA hAa ↦
        isCountableIn_of_subset hA Q.P_mem hAa.1 hQ
      exact hMA Q hQc (keepsFamily_of_hasUniformFamilies hBN hinc' hu' hQc
        (hasUniformFamilies_of_countable hQ)) (hasInjectionIn_trans Q.P_mem omega_mem aleph1In_mem
          hQ (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) D hD hDi hDd
  have hCH : ¬ CHIn N.carrier := fun h ↦
    hC (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
      (chIn_implies_dominatingNumberEqAleph1In h))
  obtain ⟨h3, h4, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hP hGCH hG
  exact ⟨⟨B, hBN, hinc', hu', hMA⟩, boundingNumberEqAleph1In hsub e1 hu hS hSf hBS, hC,
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      h3⟩, h4⟩

/-- There is a model with `𝔟 = ℵ₁`, `cov(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂` and Martin's axiom for the ccc posets
of size `ℵ₁` which keep a certain increasing family of `ℵ₁` functions unbounded. -/
theorem exists_ctm_keepingMartinAxiom :
    ∃ N : CTM.{u}, (∃ B ∈ N.carrier, Increasing (aleph1In N.carrier) B ∧
        Unbounded N.carrier (aleph1In N.carrier) B ∧ KeepingMartinAxiomIn N.carrier B) ∧
      BoundingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ HasInjectionIn N.carrier
        (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier) := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨P, hP⟩ := forcing_keepingProfile M hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, hP G hG⟩

/-- The values which adding `ℵ₂` or more random reals gives over a model of the restricted axiom
with `𝔟 = ℵ₁ < cov(ℳ)`. -/
structure RandomKeepingProfile (N : CTM.{u}) : Prop where
  /-- The splitting number is `ℵ₁`. -/
  splitting : SplittingNumberEqAleph1In N.carrier
  /-- The bounding number is `ℵ₁`. -/
  bounding : BoundingNumberEqAleph1In N.carrier
  /-- The dominating number is not `ℵ₁`. -/
  dominating : ¬ DominatingNumberEqAleph1In N.carrier
  /-- Every set of `ℵ₁` reals is meagre. -/
  uniformity : ¬ MeagreUniformityEqAleph1In N.carrier
  /-- The real line is a union of `ℵ₁` meagre sets. -/
  covering : MeagreCoveringEqAleph1In N.carrier
  /-- Every `Q`-set of reals is countable. -/
  qSet : ¬ ExistsQSetIn N.carrier
  /-- There is no binary Souslin tree. -/
  souslin : ¬ ExistsBinarySouslinTreeIn N.carrier

/-- Adding at least `ℵ₂` random reals to a model of Martin's axiom for the posets which keep an
unbounded family, with `𝔟 = ℵ₁ < cov(ℳ)`. -/
theorem randomPoset_keepingProfile (M : CTM.{u}) {κ B : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : κ.IsOrdinal) (hω : ZFSet.omega ⊆ κ) (h2 : aleph2In M.carrier ⊆ κ)
    (hB : B ∈ M.carrier) (hinc : Increasing (aleph1In M.carrier) B)
    (hu : Unbounded M.carrier (aleph1In M.carrier) B) (hMA : KeepingMartinAxiomIn M.carrier B)
    (hb : BoundingNumberEqAleph1In M.carrier) (hC : ¬ MeagreCoveringEqAleph1In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    RandomKeepingProfile (M.extend (randomPoset M.carrier κ hκ hω) hG) := by
  have h1 : aleph1In M.carrier ⊆ κ := fun _ h ↦
    h2 (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In h)
  have hprod := hasInjectionIn_infinite_ord_prod_omega (M := M.carrier) hκ ho hω
  have hs := randomPoset_existsSierpinskiSetIn M hκ hω h1 hprod hG
  exact ⟨existsSierpinskiSetIn_implies_splittingNumberEqAleph1In hs,
    (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mpr hb,
    fun h ↦ hC (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
      ((randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG).mp h)),
    randomPoset_not_meagreUniformityEqAleph1In M hκ hω h2 hprod hG,
    existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hs,
    randomPoset_not_existsQSetIn M hκ hω h1 hG,
    (randomMeasureRep hκ hω).not_existsBinarySouslinTreeIn_of_keepingMartinAxiom
      (randomPoset_hasCCC hκ hω) hB hinc hu hMA hG⟩

/-- There is a model with `𝔠 = 2^ℵ₁ = ℵ₂`, `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`, `𝔡, non(ℳ) > ℵ₁`, no Souslin
trees and no uncountable `Q`-sets. -/
theorem exists_ctm_random_over_keeping :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      RandomKeepingProfile N := by
  obtain ⟨M, ⟨B, hB, hinc, hu, hMA⟩, hb, hC, hc, hp⟩ := exists_ctm_keepingMartinAxiom.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  exact ⟨M.extend (randomAleph2 M) hG, randomAleph2_continuum M hG hc.2,
    (randomAleph2_power_iff M hG hc.2).mpr hp, randomPoset_keepingProfile M aleph2In_mem
      isOrdinal_aleph2In (omega_subset_alephNatIn 2) (fun _ h ↦ h) hB hinc hu hMA hb hC hG⟩

/-- There is a model with `2^ℵ₁ > 𝔠`, `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`, `𝔡, non(ℳ) > ℵ₁` and no Souslin
trees. -/
theorem exists_ctm_random_over_keeping_large_power :
    ∃ N : CTM.{u}, ¬ PowerAleph1EqContinuumIn N.carrier ∧ RandomKeepingProfile N := by
  obtain ⟨M, ⟨B, hB, hinc, hu, hMA⟩, hb, hC, -, -⟩ := exists_ctm_keepingMartinAxiom.{u}
  obtain ⟨κ, hκ, hcard, h2, hF, hc, t, ht, htf, htd, htc, hts⟩ := exists_strong_limit M.carrier
  have hω : ZFSet.omega ⊆ κ := fun _ h ↦ h2 (omega_subset_alephNatIn 2 h)
  let P := randomPoset M.carrier κ hκ hω
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, not_power_of_short_union M hκ hcard hω hF hc ht htf htd htc hts hG,
    randomPoset_keepingProfile M hκ hcard.1 hω h2 hB hinc hu hMA hb hC hG⟩

end TopologyByExample.Forcing
