/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.LabelledPairs.Statement
public import TopologyByExample.Forcing.Principles.MartinTower
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Constructible.DiamondStat.Model
import TopologyByExample.Forcing.LabelledPairs.Filters
import TopologyByExample.Forcing.LabelledPairs.Iteration
import TopologyByExample.Forcing.NSVTower.ChainCondition
import TopologyByExample.Forcing.OCAZFC.Small
import TopologyByExample.Forcing.Preservation.CCCClubs
import TopologyByExample.Forcing.Preservation.GCH
import TopologyByExample.Forcing.Preservation.PowerBounds
import TopologyByExample.Forcing.Preservation.PropertyK
import TopologyByExample.Forcing.SouslinExtension.Sequences
import TopologyByExample.Forcing.UniformisingRows.ProductTower

/-!
# Labelled crossing with Martin's axiom and an NSV tower

Over a constructible ground, intersect an increasing tower with a Cohen real.
The product of the posets for the old clubs is ccc. Preserve its chain condition
while meeting the requirements for Martin's axiom and adding cliques on labelled
families. In the last model the tower posets are σ-centred, which removes the
restriction to orders whose product with the prescribed order is ccc.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel OCAZFC LabelledPairs

/-- Martin's axiom at `ℵ₁`, labelled crossing and a tower satisfying the restricted
Martin axioms for the NSV orders can hold simultaneously. -/
theorem realised_martinAxiom_labelledCrossing_tower : ∃ N : CTM.{u},
    martinAxiom.Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn N.carrier ∧ LabelledCrossingIn N.carrier ∧
      ExistsMartinNSVTowerIn N.carrier := by
  obtain ⟨V, hL, hGCH₀, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨D, hD, hDt⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hGCH₀)
  have hz : zfNat.{u} 1 ∈ V.carrier := trans omega_mem (zfNat_mem_omega 1)
  let P := cohenPoset V.carrier (zfNat 1) hz
  have hp : IsCountableIn V.carrier P.P := cohenPoset_one_isCountableIn
  have hcc : HasCCC V.carrier P := cohenPoset_hasCCC hz
  obtain ⟨Gc, hGc, -⟩ := exists_generic V P P.one_mem_P
  let M := V.extend P hGc
  have hV : V.carrier ⊆ M.carrier := subset_genericExtension _ hGc.one_mem
  have h1 := ccc_aleph1In_eq V P hcc hGc
  have hGCH := ccc_small_preserves_gchIn V P hcc (hasInjectionIn_trans P.P_mem omega_mem
    aleph1In_mem hp (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hGCH₀ hGc
  have hg := HasGuesses.extend (exists_guessing_sequence (diamondStatIn_of_satisfies_axL hL))
    hGCH₀ hp hGc
  obtain ⟨A, hA, hAt, hAD⟩ := exists_cohen_intersected_tower V hD hDt hGc
  have hc := cohenReal1_mem V hGc
  have hcω : cohenReal1 V hGc ⊆ ZFSet.omega := fun n hn ↦ ((mem_cohenReal1_iff V hGc).mp hn).1
  let T := prodPoset (pointPoset M.carrier) (nsvProdPoset V.carrier M.carrier hV hD hc)
  have hT : HasCCC M.carrier T := pointPoset_prod_hasCCC (nsvProdPoset_hasCCC V hD hDt hGc)
  obtain ⟨B, S⟩ := exists_schedule (M := M) T hGCH hg
  let Q := B.poset B.index_top
  have hQ : HasCCC M.carrier Q := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M Q Q.one_mem_P
  let N := M.extend Q hG
  have H := S.productMartin hT hG
  have hMA := S.martinAxiomAleph1In hG (H.hasCCC_prod h1
    (fun _ hx ↦ ZFSet.mem_singleton.mp hx) fun _ hF _ hZ ↦
      ccc_exists_ground_cover M Q hQ hG hF hZ)
  have hCH : ¬ CHIn N.carrier := fun h ↦ chIn_implies_not_martinAxiomAleph1In h hMA
  obtain ⟨hc2, -, hpc⟩ := ccc_aleph2_poset_cardinal_bounds M Q hQ
    (hasInjectionIn_fsDomain_aleph2 (M := M.carrier)) hGCH hG
  refine ⟨N, holds_martinAxiom hMA,
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
      aleph1In_mem hCH, hc2⟩, hpc, S.labelledCrossingIn hT hGCH hG,
    H.existsMartinNSVTowerIn h1 hcω hAD hA hAt fun C hC hCc ↦ ?_⟩
  obtain ⟨C₁, hC₁, hC₁c, h₁⟩ := ccc_club_contains_ground_club M Q hQ hG hC hCc
  obtain ⟨C₀, hC₀, hC₀c, h₀⟩ := ccc_club_contains_ground_club V P hcc hGc hC₁ hC₁c
  exact ⟨C₀, hC₀, hC₀c, h₀.trans h₁⟩

assert_standard_axioms realised_martinAxiom_labelledCrossing_tower

end TopologyByExample.Forcing.UniverseProfile
