/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.OCAZFC.Model
public import TopologyByExample.Forcing.Preservation.CCCClubs

/-!
# Independence of the Open Colouring Axiom and of the existence of NSV towers

* `exists_ctm_oca_aleph1_ma_aleph1`: a model of `OCA(ℵ₁)`, `MA(ℵ₁)` and `𝔠 = 2^{ℵ₁} = ℵ₂`,
  with the values of the cardinal characteristics and of the other tracked axioms.
* `ocaAleph1_independent_of_zfc`, `existsNSVTower_independent_of_zfc`: ZFC decides neither
  `OCA(ℵ₁)` nor the existence of an NSV tower. The second model for this is a model of `MA(ℵ₁)`
  with an NSV tower.

This file was written by Gemini (Google's AI model), and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model), working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open ZFFormula OCAZFC

/-- **A model of `OCA(ℵ₁)` and `MA(ℵ₁)`.** Some countable transitive model of ZFC satisfies
`OCA(ℵ₁)`, `MA(ℵ₁)`, `MA(σ-centred)`, `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠` and `𝔭 = 𝔱 = 𝔠`. It satisfies none of
`CH`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, `𝔰 = ℵ₁`, `♢` and `♣*`, and it has
neither a binary Souslin tree nor an NSV tower. -/
theorem exists_ctm_oca_aleph1_ma_aleph1 :
    ∃ M₈ : CTM.{u},
      OCAAleph1In M₈.carrier ∧
      MartinAxiomAleph1In M₈.carrier ∧
      ContinuumEqAleph2In M₈.carrier ∧
      ¬ ContinuumGtAleph2In M₈.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M₈.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M₈.carrier ∧
      PowerAleph1EqContinuumIn M₈.carrier ∧
      ¬ CHIn M₈.carrier ∧
      ¬ BoundingNumberEqAleph1In M₈.carrier ∧
      ¬ TowerNumberEqAleph1In M₈.carrier ∧
      TowerNumberEqContinuumIn M₈.carrier ∧
      ¬ SplittingNumberEqAleph1In M₈.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M₈.carrier ∧
      MartinAxiomSigmaCentredIn M₈.carrier ∧
      ¬ DiamondIn M₈.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M₈.carrier ∧
      ¬ ClubGuessingStarIn M₈.carrier ∧
      ¬ ExistsNSVTowerIn M₈.carrier := by
  obtain ⟨N, hO, hMA, hc, hp, hpc, hnsv⟩ := exists_ctm_oca_ma_aleph1.{u}
  have ht := martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hCH : ¬ CHIn N.carrier := fun h ↦ ht (chIn_implies_towerNumberEqAleph1In h)
  have hσ := martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn hMA hc
  exact ⟨N, ocaIn_implies_ocaAleph1In hO, hMA, hc,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hc,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hc, hpc, hp, hCH,
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA, ht,
    towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2 ht hc.2,
    martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA,
    martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hσ, hσ,
    fun h ↦ hCH (diamondIn_implies_chIn h),
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA,
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA, hnsv⟩

/-- ZFC does not prove `OCA(ℵ₁)`, which fails in a model of `MA(ℵ₁)` with an NSV tower. -/
theorem not_provable_zfc_ocaAleph1 : ¬ Provable zfcTheory ocaAleph1Sentence := by
  apply not_provable_zfc_of_ctm
  obtain ⟨M, hMA, _, _, _, _, _, _, _, _, hNSV⟩ := exists_ctm_nsv_ma_aleph1.{0}
  exact ⟨M, fun h ↦ ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn
    (satisfies_ocaAleph1Sentence.mp h) hMA hNSV⟩

/-- ZFC does not refute `OCA(ℵ₁)`. -/
theorem not_provable_zfc_not_ocaAleph1 : ¬ Provable zfcTheory (.not ocaAleph1Sentence) := by
  apply not_provable_zfc_not_of_ctm
  obtain ⟨M, h, -⟩ := exists_ctm_oca_ma_aleph1.{0}
  exact ⟨M, satisfies_ocaAleph1Sentence.mpr (ocaIn_implies_ocaAleph1In h)⟩

/-- **`OCA(ℵ₁)` is independent of ZFC.** -/
theorem ocaAleph1_independent_of_zfc :
    ¬ Provable zfcTheory ocaAleph1Sentence ∧
    ¬ Provable zfcTheory (.not ocaAleph1Sentence) :=
  ⟨not_provable_zfc_ocaAleph1, not_provable_zfc_not_ocaAleph1⟩

/-- ZFC does not prove that there is an NSV tower. -/
theorem not_provable_zfc_existsNSVTower : ¬ Provable zfcTheory existsNSVTowerSentence := by
  apply not_provable_zfc_of_ctm
  obtain ⟨M, -, -, -, -, -, h⟩ := exists_ctm_oca_ma_aleph1.{0}
  exact ⟨M, fun hs ↦ h (satisfies_existsNSVTowerSentence.mp hs)⟩

/-- **The existence of an NSV tower is independent of ZFC.** -/
theorem existsNSVTower_independent_of_zfc :
    ¬ Provable zfcTheory existsNSVTowerSentence ∧
    ¬ Provable zfcTheory (.not existsNSVTowerSentence) :=
  ⟨not_provable_zfc_existsNSVTower, not_provable_zfc_not_existsNSVTower⟩

end TopologyByExample.Forcing
