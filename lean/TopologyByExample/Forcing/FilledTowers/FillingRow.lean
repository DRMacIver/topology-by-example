/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.MixedIteration.Axiom
public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.MixedIteration.Base
import TopologyByExample.Forcing.MixedIteration.Posets
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Exists
import TopologyByExample.Forcing.FilledTowers.Fills
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# Large tower number and Souslin's hypothesis with a nontrivial automorphism, without `MA(ℵ₁)`

There is a model with `𝔱 > ℵ₁` and `𝔠 = ℵ₂`, without Souslin trees, in which `MA(ℵ₁)` fails and
some automorphism of the subsets of `ω` modulo finite sets is not given by a self-map of `ω`. It is
the last model of a finite support iteration of length `ω₂` over a model of GCH. Tower forcings are
used at the stages which are not successors. The other stages use all posets of size `ℵ₁` which
keep a fixed family of partial functions filling. The tower forcings keep it filling as well. Such
a family prevents `MA(ℵ₁)`, while `σ`-centred posets and Souslin trees keep every filling family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- Suppose that all stages of the iteration are filling, and that the iteration uses each name
which makes a filling two-step iteration at all late stages. Then in the last model Martin's axiom
holds for `σ`-centred posets, there are no Souslin trees, `MA(ℵ₁)` fails and `𝔠 = ℵ₂`. -/
theorem Filling.final_model {M : CTM.{u}} (B : Book M) (hGCH : GCHIn M.carrier)
    {f : ZFSet.{u}} (hf : f ∈ M.carrier) (hfi : IsFunction f) (hrec : Recurs (aleph1In M.carrier) f)
    (hs : ∀ α, B.Index α →
      FillsRel M.carrier (aleph1In M.carrier) f (fsDomain M.carrier α) (fsIterLe M.carrier B.f α))
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ α ∈ aleph2In M.carrier, α₀ ∈ α →
        StageFills M.carrier f α (fsIterLe M.carrier B.f α) F) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    MartinAxiomSigmaCentredIn (M.extend _ hG).carrier ∧
      ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier ∧
      ¬ MartinAxiomAleph1In (M.extend _ hG).carrier ∧ ¬ CHIn (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier := by
  let P := B.poset B.index_top
  let N := M.extend P hG
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hfN : f ∈ N.carrier := subset_genericExtension P hG.one_mem hf
  have hNf : Fills N.carrier (aleph1In N.carrier) f :=
    h1 ▸ fills_of_fillsRel M P aleph1In_mem hf (hs _ B.index_top) hG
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
      (ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2 hGCH hG).1⟩
  refine ⟨b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc, ?_,
    not_martinAxiomAleph1In hfN hfi hNf (h1 ▸ hrec), hCH, hc⟩
  rintro ⟨T, hTN, hT⟩
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := hT.exists_not_filter hTN
  obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := hMA (b3SouslinTreePoset T hTN hT)
    (souslinTree_empty_and_inj hTN hT).2 (fillsRel_souslinTree N hfN hNf hTN hT) h𝒟 h𝒟i h𝒟d
  exact hno H hH hHT hHd hHm

/-- There is a model with `𝔱 > ℵ₁`, `cov(ℳ) > ℵ₁` and `𝔠 = ℵ₂`, without Souslin trees, in which
`MA(ℵ₁)` fails and some automorphism of the subsets of `ω` modulo finite sets is not given by a
self-map of `ω`. -/
theorem UniverseProfile.exists_largeTowerNumber_noTree_nontrivialAutomorphism : ∃ N : CTM.{u},
    (largeTowerNumber true).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, -, hGCH, -, -⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨f, hf, hff, hfill, hrec⟩ := Filling.exists_fills_of_chIn hCH
  have hfi := isFunction_of_isFunc hff
  obtain ⟨D, hT, ok, hD⟩ := MixedTower.exists_code hCH MixedTower.limitStages_mem
    MixedTower.limitStages_subset (fun _ ↦ MixedTower.exists_limitStage_above)
    fun _ ↦ MixedTower.exists_prev
  obtain ⟨B, ht, hBs, hB⟩ :=
    MixedTower.exists_book ok hT hGCH (Filling.definable_stageFills hf)
  let P := B.poset B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hsc, hST, hMA, hCH', hc⟩ := Filling.final_model B hGCH hf hfi hrec
    (fun α hα ↦ MixedTower.fillsRel_stages ok ht hfi hfill hBs hα)
    (fun F hF α₀ hα₀ h ↦ let ⟨α, hα, h, _, h'⟩ := hB F hF α₀ hα₀ h; ⟨α, hα, h, h'⟩) hG
  have h𝔱 : ¬ TowerNumberEqAleph1In (M.extend P hG).carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH' h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hsc))
  exact ⟨M.extend P hG, holds_largeTowerNumber h𝔱
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hsc hCH') hMA true
    (iff_of_true rfl hST), hc, MixedTower.nontrivialAutomorphismIn hG hT ok hD ht⟩

assert_standard_axioms UniverseProfile.exists_largeTowerNumber_noTree_nontrivialAutomorphism

end TopologyByExample.Forcing
