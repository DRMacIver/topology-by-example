/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Logic.ZFC
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.NSVTower.Sentence
import TopologyByExample.Forcing.Iteration.FiniteSupport.PowerBounds
import TopologyByExample.Forcing.NSVTower.CentredModel
import TopologyByExample.Forcing.NSVTower.Extension
import TopologyByExample.Forcing.Cardinals.TowerLength
import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
import TopologyByExample.Forcing.MartinAxiom.Hechler
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
import TopologyByExample.Forcing.Preservation.SmallPower

/-!
# A model with an NSV tower

There is a countable transitive model of ZFC and Martin's axiom for `ℵ₁` dense sets which has an NSV
tower. In it the continuum, the tower number and `2^ℵ₁` are `ℵ₂`. So ZFC does not refute the
existence of such a tower.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
The shared arguments for models with towers were written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

section

/-- The iteration producing `MA(ℵ₁)` with an NSV tower preserves `2^ℵ₂ ≤ ℵ₃`. -/
theorem exists_ctm_nsv_ma_aleph1_with_power_bound :
    ∃ M : CTM.{u},
      HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier)) (aleph3In M.carrier) ∧
      MartinAxiomAleph1In M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ CHIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqAleph1In M.carrier ∧
      TowerNumberEqContinuumIn M.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ ClubGuessingStarIn M.carrier ∧
      ExistsNSVTowerIn M.carrier := by
  obtain ⟨M₀, hp₂, hp, hA, -⟩ := exists_ctm_sigmaCentredNSVTower_with_power_bound.{u}
  obtain ⟨book, hb, hbf, hbh⟩ := exists_fsBookkeeping_of_pow1To2 hp
  let P := fsIterPoset M₀.carrier book hb hbf (aleph2In M₀.carrier) (ZFSet.mem_insert _ _)
  have hP : HasCCC M₀.carrier P := fsIter_hasCCC M₀ hb hbf _ _
  obtain ⟨G, hG, -⟩ := exists_generic M₀ P P.one_mem_P
  obtain ⟨hpω, hp1⟩ :=
    ccc_aleph2_poset_pow1To2_of_pow1To2 M₀ P hP hasInjectionIn_fsDomain_aleph2 hp hG
  have hMA := fsIter_satisfies_MA_aleph1 M₀ hb hbf hbh hG
  have ht := martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hCH := hMA.sigmaCentred.not_chIn
  have h2 := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem hCH
  have hp₂' := ccc_small_preserves_power_le_alephNat M₀ P hP hG (i := 2) (j := 3)
    hasInjectionIn_fsDomain_aleph2 hp₂
  exact ⟨M₀.extend P hG, hp₂', hMA, ⟨h2, hpω⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
    aleph2In_mem (powersetIn_mem omega_mem) hp1 h2, hCH,
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA, ht,
    towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2 ht hpω,
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA,
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA,
    existsSigmaCentredNSVTowerIn_implies_existsNSVTowerIn (hA.extend M₀ P hP hG)⟩

/-- There is a countable transitive model of ZFC and `MA(ℵ₁)` in which `2^ℵ₁ = 𝔱 = 𝔠 = ℵ₂`, the
bounding number is not `ℵ₁`, there is no binary Souslin tree, `♣*` fails and there is an NSV tower
(Nyikos–Soukup–Veličković 1995, Theorem 0.6). -/
theorem exists_ctm_nsv_ma_aleph1 :
    ∃ M : CTM.{u},
      MartinAxiomAleph1In M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ CHIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqAleph1In M.carrier ∧
      TowerNumberEqContinuumIn M.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ ClubGuessingStarIn M.carrier ∧
      ExistsNSVTowerIn M.carrier := by
  obtain ⟨M, -, h⟩ := exists_ctm_nsv_ma_aleph1_with_power_bound.{u}
  exact ⟨M, h⟩

/-- ZFC does not prove the negation of `existsNSVTowerSentence`. -/
theorem not_provable_zfc_not_existsNSVTower :
    ¬ Provable zfcTheory (.not existsNSVTowerSentence) := by
  apply not_provable_zfc_not_of_ctm
  obtain ⟨M, _, _, _, _, _, _, _, _, _, hNSV⟩ := exists_ctm_nsv_ma_aleph1.{0}
  exact ⟨M, satisfies_existsNSVTowerSentence.mpr hNSV⟩

end

end TopologyByExample.Forcing
