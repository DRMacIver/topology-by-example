/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Ground
public import TopologyByExample.Forcing.FillingAxiom.Model
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.MixedIteration.Base
import TopologyByExample.Forcing.MixedIteration.Posets
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.Universe.QSet
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# The common conclusions of two filling iterations

A family which stays filling through the iteration and a listing of
the names which eventually pass the test suffice for Martin's axiom for
filling posets. Both the ordinary and the mixed tower iteration fit this
criterion. The latter gives the axiom alongside a nontrivial automorphism.

This adapts `FillingAxiom.Model` and `FilledTowers.FillingRow`, by Claude
(Anthropic's AI model). This file was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel Filling

/-- Joint output, before choosing which statements to retain at the boundary. -/
structure FillingResult (N : CTM.{u}) : Prop where
  filling : FillingMartinAxiomIn N.carrier
  sigma : MartinAxiomSigmaCentredIn N.carrier
  noTree : ¬ ExistsBinarySouslinTreeIn N.carrier
  not_martin : ¬ MartinAxiomAleph1In N.carrier
  not_ch : ¬ CHIn N.carrier
  continuum : ContinuumEqAleph2In N.carrier

namespace FillingResult

variable {N : CTM.{u}} (h : FillingResult N)

include h

theorem tower : ¬ TowerNumberEqAleph1In N.carrier := fun ht ↦
  not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn h.not_ch ht
    (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
      (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn h.sigma))

theorem power : PowerAleph1EqContinuumIn N.carrier :=
  (existsQSetIn_of_not_towerNumberEqAleph1In h.tower).powerAleph1EqContinuumIn

theorem profile : (UniverseProfile.largeTowerNumber true).Holds N.carrier :=
  UniverseProfile.holds_largeTowerNumber h.tower
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In h.sigma h.not_ch)
    h.not_martin true (iff_of_true rfl h.noTree)

end FillingResult

theorem filling_values {M : CTM.{u}} (B : Book M) (hg : GCHIn M.carrier)
    {f : ZFSet.{u}} (hf : f ∈ M.carrier)
    (hff : ZFSet.IsFunc (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) ZFSet.omega f)
    (hrec : Filling.Recurs (aleph1In M.carrier) f)
    (hs : ∀ α, B.Index α →
      Filling.FillsRel M.carrier (aleph1In M.carrier) f
        (fsDomain M.carrier α) (fsIterLe M.carrier B.f α))
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ α ∈ aleph2In M.carrier, α₀ ∈ α →
        Filling.StageFills M.carrier f α (fsIterLe M.carrier B.f α) F) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    FillingResult (M.extend _ hG) := by
  let P := B.poset B.index_top
  let N := M.extend P hG
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hfN : f ∈ N.carrier := subset_genericExtension P hG.one_mem hf
  have hNf : Fills N.carrier (aleph1In N.carrier) f :=
    h1 ▸ fills_of_fillsRel M P aleph1In_mem hf (hs _ B.index_top) hG
  have hfi := isFunction_of_isFunc hff
  -- Martin's axiom for filling posets of size at most `ℵ₁`
  have hMA (Q : ForcingPoset N.carrier) (hQ : HasInjectionIn N.carrier Q.P (aleph1In N.carrier))
      (hQf : FillsRel N.carrier (aleph1In N.carrier) f Q.P Q.le) {𝒟 : ZFSet.{u}}
      (h𝒟 : 𝒟 ∈ N.carrier) (h𝒟i : HasInjectionIn N.carrier 𝒟 (aleph1In N.carrier))
      (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) := exists_filter B.mem B.func hf hfi hs hhit hG Q
        (h1 ▸ hQ) (h1 ▸ hQf) h𝒟 (h1 ▸ h𝒟i) h𝒟d
  have hsc : b3MAaleph1SigmaCentred N.carrier := fun Q hQs hQ 𝒟 h𝒟 h𝒟i h𝒟d ↦
    hMA Q hQ (fillsRel_of_isSigmaCentredIn hNf hQs) h𝒟 h𝒟i h𝒟d
  have hCH : ¬ CHIn N.carrier := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hsc
      (chIn_implies_boundingNumberEqAleph1In h)
  have hc : ContinuumEqAleph2In N.carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      (ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2 hg hG).1⟩
  refine ⟨fillingMartinAxiomIn_of_forcingPoset hfN (h1.symm ▸ hff) hNf
      fun Q hQ hQf _ hD hi hd ↦ hMA Q hQ hQf hD hi hd,
    b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc, ?_,
    not_martinAxiomAleph1In hfN hfi hNf (h1 ▸ hrec), hCH, hc⟩
  rintro ⟨T, hTN, hT⟩
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := hT.exists_not_filter hTN
  obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := hMA (b3SouslinTreePoset T hTN hT)
    (souslinTree_empty_and_inj hTN hT).2 (fillsRel_souslinTree N hfN hNf hTN hT) h𝒟 h𝒟i h𝒟d
  exact hno H hH hHT hHd hHm

end TopologyByExample.Forcing.Signed
