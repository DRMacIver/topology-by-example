/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.Cardinals
public import TopologyByExample.Forcing.Preservation.PowerBounds
public import TopologyByExample.Forcing.Sentences.BlocksReals

/-!
# A model of CH with a large power of the continuum

Adding many subsets of `ω₁` to the constructible universe gives a model of CH in which the power set
of the continuum has at least `ℵ_ω` elements.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

/-- A countable transitive model of ZFC satisfying `CH`, `¬ (ℵ_ω ≤ 𝔠)`, `ℵ_ω ≤ 2^𝔠` (separating
`2^𝔠` from `𝔠`), a normal binary Souslin tree, `𝔰 = ℵ₁`, `𝔭 = 𝔠`, `MA(σ-centred)`, `¬ (2^{ℵ₁} =
𝔠)`, and `¬ MA(ℵ₁)`. -/
theorem exists_ctm_ch_large_powerContinuum :
    ∃ M : CTM.{u},
      CHIn M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  let κ := cardSuccIn M₀.carrier (alephOmegaIn M₀.carrier)
  have hκM : κ ∈ M₀.carrier := cardSuccIn_mem (M := M₀.carrier) alephOmegaIn_mem
  let poset := addOmega1Poset M₀.carrier κ hκM
  have hClosed : IsCountablyClosedIn M₀.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have hcc : HasAleph2CC M₀.carrier poset := addOmega1Poset_aleph2_cc_of_ch hCH₀ hκM
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let M5a := M₀.extend poset hG
  have hCH : CHIn M5a.carrier := countablyClosed_preserves_chIn M₀ poset hClosed hG hCH₀
  have hST : ExistsBinarySouslinTreeIn M5a.carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      countablyClosed_preserves_souslin_tree M₀ poset hClosed hG hT₀M hT₀⟩
  have hAωEq : alephOmegaIn M5a.carrier = alephOmegaIn M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephOmega M₀ poset hClosed hcc hG
  have hκToPow1 := addOmega1Poset_adds_kappa_subsets M₀ hκM hG
  have hPowGe : PowerContinuumGeAlephOmegaIn M5a.carrier := by
    have : TransitiveModel M5a.carrier := M5a.model
    have hAωSubκ : alephOmegaIn M5a.carrier ⊆ κ := by
      rw [hAωEq]
      have : TransitiveModel M₀.carrier := M₀.model
      exact (isOrdinal_cardSuccIn alephOmegaIn_mem).isTransitive _
        (mem_cardSuccIn_of_isOrdinal alephOmegaIn_mem isOrdinal_alephOmegaIn)
    have h1ToPowW : HasInjectionIn M5a.carrier (aleph1In M5a.carrier)
        (TransitiveModel.powersetIn M5a.carrier ZFSet.omega) :=
      hasInjectionIn_cardSuccIn_powersetIn TransitiveModel.omega_mem
    have hPow1ToPPW : HasInjectionIn M5a.carrier
        (TransitiveModel.powersetIn M5a.carrier (aleph1In M5a.carrier))
        (TransitiveModel.powersetIn M5a.carrier
          (TransitiveModel.powersetIn M5a.carrier ZFSet.omega)) :=
      hasInjectionIn_powersetIn_of_hasInjectionIn aleph1In_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) h1ToPowW
    exact hasInjectionIn_trans alephOmegaIn_mem (subset_genericExtension poset hG.one_mem hκM)
      (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
      (hasInjectionIn_of_subset alephOmegaIn_mem hAωSubκ)
      (hasInjectionIn_trans (subset_genericExtension poset hG.one_mem hκM)
        (TransitiveModel.powersetIn_mem aleph1In_mem)
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        hκToPow1 hPow1ToPPW)
  exact ⟨M5a, hCH,
    chIn_implies_not_continuumGeAlephOmegaIn hCH,
    hPowGe, hST,
    chIn_implies_splittingNumberEqAleph1In hCH,
    chIn_implies_pseudoIntersectionNumberEqContinuumIn hCH,
    chIn_implies_martinAxiomSigmaCentredIn hCH,
    chIn_implies_not_powerAleph1EqContinuumIn hCH,
    chIn_implies_not_martinAxiomAleph1In hCH⟩

end

end TopologyByExample.Forcing
