/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelGuesses.Steps
public import TopologyByExample.Forcing.HechlerSouslin.Trees
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.CantorSpace.CountableForcing
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.HechlerSouslin.Catch
import TopologyByExample.Forcing.HechlerSouslin.Stages
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.Preservation.SigmaCentred
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Separation with a small nonmeagre set and no Souslin tree

Iterate the orders with countable traces which preserve a designated coherent Souslin
tree. This gives a forcing axiom strong enough to destroy all Souslin trees after adding
a branch to the designated tree. Countable traces keep the original small nonmeagre set.
The final branch gives separation and unpredictability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree CoherentNormality

namespace HechlerSouslin

/-- Countable posets have countable traces and preserve the chain condition of `T`. -/
theorem MartinAxiomTraces.not_meagreCovering {V : Set ZFSet.{u}} [TransitiveModel V]
    {T : ForcingPoset V} (h : MartinAxiomTraces V T) (hT : HasCCC V T) :
    ¬ MeagreCoveringEqAleph1In V := by
  refine not_meagreCoveringEqAleph1In_of_countable_forcing fun Q hQ ↦ h Q
    (prod_hasCCC_of_sigmaCentred Q T (isSigmaCentredIn_of_isCountableIn Q hQ) hT) ?_
    (hasInjectionIn_trans Q.P_mem omega_mem aleph1In_mem hQ
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  exact fun _ _ _ _ ↦ ⟨Q.P, Q.P_mem, fun _ h ↦ h, hQ, fun p hp ↦ ⟨p, hp, fun _ _ ↦ Iff.rfl⟩⟩

/-- Forcing with the coherent tree over a model of the trace axiom gives Souslin's
hypothesis. At continuum `ℵ₂`, just three cardinal values remain to specify. -/
theorem MartinAxiomTraces.exists_withoutTree {V : CTM.{u}} {S : ZFSet.{u}}
    {hS : S ∈ V.carrier} {hT : IsBinarySouslinTreeIn V.carrier S}
    (hMA : MartinAxiomTraces V.carrier (souslinTreePoset S hS hT)) (hco : Coherent S)
    (hc : ContinuumEqAleph2In V.carrier) (hp : PowerAleph1EqContinuumIn V.carrier)
    {s b n : Bool} (hs : s ↔ SplittingNumberEqAleph1In V.carrier)
    (hb : b ↔ ¬ BoundingNumberEqAleph1In V.carrier)
    (hn : n ↔ ¬ MeagreUniformityEqAleph1In V.carrier) :
    ∃ N, TreeExtension V N ∧
      (UniverseProfile.withoutTree false s b true true n false false).Holds N.carrier := by
  obtain ⟨G, hG, -⟩ := exists_generic V (souslinTreePoset S hS hT) (ForcingPoset.one_mem_P _)
  have h : TreeExtension V (V.extend _ hG) := .mk hS hT hG
  have hcov := mt (souslinTree_meagreCoveringEqAleph1In_iff V hS hT hG).mp
    (hMA.not_meagreCovering (souslinTreePoset_hasCCC S hS hT))
  have hv := InvariantValues.of_large (c := true)
    (hs.trans (souslinTree_splittingNumberEqAleph1In_iff V hS hT hG).symm)
    (hb.trans (not_congr (souslinTree_boundingNumberEqAleph1In_iff V hS hT hG).symm))
    (iff_of_true rfl hcov)
    (hn.trans (not_congr (souslinTree_meagreUniformityEqAleph1In_iff V hS hT hG).symm))
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  exact ⟨_, h, hv.holds_withoutTree
    (continuumEqAleph2In_implies_not_chIn (h.continuumEqAleph2In hc))
    (iff_of_false Bool.false_ne_true
      (not_not_intro ((souslinTree_powerAleph1EqContinuumIn_iff V hS hT hG).mpr hp)))
    (not_existsBinarySouslinTreeIn V hS hT hco hMA hG)
    (souslinTree_not_existsQSetIn V hS hT hG)⟩

/-- A coherent Souslin tree with Martin's axiom for countable traces, `non(ℳ) = ℵ₁`
and `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_traces_small_uniformity :
    ∃ (N : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S),
      Coherent S ∧ MartinAxiomTraces N.carrier (souslinTreePoset S hS hT) ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hS, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  obtain ⟨b, hb, hbf, hbook, hhit⟩ := FSBook.exists_book_always M
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) pureFormula_adm hS
  let B : Book M := ⟨b, hb, hbf⟩
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hSN : S ∈ N := subset_genericExtension P hG.one_mem hS
  have hTN : IsBinarySouslinTreeIn N S :=
    stage_souslin hb hbf (fun α hα hg ↦ .inl (hbook α hα hg)) hS hT B.index_top hG
  have hMA : MartinAxiomTraces N (souslinTreePoset S hSN hTN) :=
    fun Q hQc hQt hQ 𝒟 h𝒟 h𝒟i h𝒟d ↦ exists_filter (hSN := hSN) (hTN := hTN) (Q := Q) hb hbf
      (fun α hα hg ↦ .inl (hbook α hα hg)) hhit hS hT hG hQ hQc hQt h𝒟 h𝒟i h𝒟d
  have hcov := hMA.not_meagreCovering (souslinTreePoset_hasCCC S hSN hTN)
  obtain ⟨hc, hp⟩ := B.cardinals_of_not_meagreCovering hGCH hG hcov
  have hn := B.meagreUniformity_of_traces (gchIn_implies_chIn hGCH)
    (fun α hα hg K hK ↦ Admissible.traces (hbook α hα hg K hK)) hG
  exact ⟨M.extend P hG, S, hSN, hTN, coherent_of_merging hS hT hm, hMA, hc, hp, hn, hcov⟩

end HechlerSouslin

/-- Separation, unpredictability and missed Borel guesses with `𝔰 = 𝔟 = non(ℳ) = ℵ₁`,
`𝔡 = cov(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`, no uncountable Q-set and no Souslin tree. -/
theorem UniverseProfile.exists_cohen_noTree_separation :
    ∃ N : CTM.{u}, (UniverseProfile.withoutTree false true false true true false false false).Holds
      N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨V, S, hS, hT, hco, hMA, hc, hp, hn, -⟩ :=
    HechlerSouslin.exists_ctm_traces_small_uniformity.{u}
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  obtain ⟨N, h, hN⟩ := hMA.exists_withoutTree (V := V) (s := true) hco hc hp
    (iff_of_true rfl hs) (iff_of_false Bool.false_ne_true (not_not_intro hb))
    (iff_of_false Bool.false_ne_true (not_not_intro hn))
  exact ⟨N, hN, h.continuumEqAleph2In hc, h.borelGuessesMissedIn, h.separationPrincipleIn,
    h.unpredictabilityPrincipleIn⟩

assert_standard_axioms UniverseProfile.exists_cohen_noTree_separation

end TopologyByExample.Forcing
