/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Axiom
public import TopologyByExample.Forcing.MixedIteration.Base
public import TopologyByExample.Forcing.MixedIteration.Posets
public import TopologyByExample.Forcing.MixedIteration.Souslin
public import TopologyByExample.Forcing.RandomExtension.Borel
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# No Souslin trees and Martin's axiom for `σ`-centred posets without Martin's axiom

Start from a model of GCH with a filling family of functions `ω → ω` in which initial segments
recur. Iterate filling posets with finite supports in `ω₂` steps. The family is filling in the
final model, so Martin's axiom fails at `ℵ₁`. On the other hand `σ`-centred posets and Souslin
trees are filling. The final model therefore satisfies Martin's axiom for `σ`-centred posets and
has no Souslin tree. It also has `2^ℵ₀ = 2^ℵ₁ = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- There is a model with Martin's axiom for `σ`-centred posets and continuum `ℵ₂`, without
Souslin trees, in which Martin's axiom fails at `ℵ₁`. -/
theorem exists_ctm_martinAxiomSigmaCentred_noSouslin_notMartinAxiom :
    ∃ N : CTM.{u}, MartinAxiomSigmaCentredIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ MartinAxiomAleph1In N.carrier ∧
      ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨f, hf, hff, hfill, hrec⟩ := Filling.exists_fills_of_chIn (gchIn_implies_chIn hGCH)
  have hfi := isFunction_of_isFunc hff
  obtain ⟨book, hb, hbf, hbs, hhit⟩ :=
    FilteredBook.exists_book hGCH (Filling.definable_stageFills hf)
  have hs := Filling.fillsRel_fsIter hb hbf hfi hfill hbs
  let P := FilteredBook.final M hb hbf
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ _
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hfN : f ∈ N.carrier := subset_genericExtension P hG.one_mem hf
  have hNf : Filling.Fills N.carrier (aleph1In N.carrier) f :=
    h1 ▸ Filling.fills_of_fillsRel M P aleph1In_mem hf (hs _ (ZFSet.mem_insert _ _)) hG
  -- Martin's axiom for filling posets of size at most `ℵ₁`
  have hMA (Q : ForcingPoset N.carrier) (hQ : HasInjectionIn N.carrier Q.P (aleph1In N.carrier))
      (hQf : Filling.FillsRel N.carrier (aleph1In N.carrier) f Q.P Q.le) {𝒟 : ZFSet.{u}}
      (h𝒟 : 𝒟 ∈ N.carrier) (h𝒟i : HasInjectionIn N.carrier 𝒟 (aleph1In N.carrier))
      (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) := Filling.exists_filter hb hbf hf hfi hs hhit hG Q
        (h1 ▸ hQ) (h1 ▸ hQf) h𝒟 (h1 ▸ h𝒟i) h𝒟d
  have hsc : b3MAaleph1SigmaCentred N.carrier := fun Q hQs hQ 𝒟 h𝒟 h𝒟i h𝒟d ↦
    hMA Q hQ (Filling.fillsRel_of_isSigmaCentredIn hNf hQs) h𝒟 h𝒟i h𝒟d
  have hST : ¬ ExistsBinarySouslinTreeIn N.carrier := by
    rintro ⟨T, hTN, hT⟩
    obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := hT.exists_not_filter hTN
    obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := hMA (b3SouslinTreePoset T hTN hT)
      (souslinTree_empty_and_inj hTN hT).2 (Filling.fillsRel_souslinTree N hfN hNf hTN hT)
      h𝒟 h𝒟i h𝒟d
    exact hno H hH hHT hHd hHm
  have hCH : ¬ CHIn N.carrier := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hsc
      (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N.carrier (aleph2In N.carrier) (powersetIn N.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH
  obtain ⟨h3, h4, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  have hc : ContinuumEqAleph2In N.carrier := ⟨h2, h3⟩
  exact ⟨N, b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc, hST,
    Filling.not_martinAxiomAleph1In hfN hfi hNf (h1 ▸ hrec), hCH, hc,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h4 h2⟩

/-- There is a model without Souslin trees in which Martin's axiom fails at `ℵ₁`, the tower
number and the covering number of the meagre ideal are greater than `ℵ₁`, and
`2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_noTower_noSouslin_notMartinAxiom :
    ∃ N : CTM.{u}, ¬ TowerNumberEqAleph1In N.carrier ∧ ¬ ExistsBinarySouslinTreeIn N.carrier ∧
      ¬ MartinAxiomAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨N, hsc, hST, hMA, hCH, hc, hp⟩ :=
    exists_ctm_martinAxiomSigmaCentred_noSouslin_notMartinAxiom.{u}
  exact ⟨N, fun h ↦ not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
    (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
      (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hsc)),
    hST, hMA, hc, hp, martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hsc hCH⟩

end TopologyByExample.Forcing
