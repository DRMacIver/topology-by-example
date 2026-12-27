/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.Axioms.HechlerBounding
public import TopologyByExample.Forcing.CoherentTree.Martin
public import TopologyByExample.Forcing.SouslinExtension.Cardinals
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Homogeneity
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Merging
import TopologyByExample.Forcing.CoherentTree.Models

/-!
# A merging tree with the restricted Martin's axiom and its extension

This strengthens the starting model in `Forcing.CoherentTree.Models` by retaining
absolute closure under merging, for the construction of Larson and Todorčević,
*Katětov's problem*. See also Larson and Tall, *Locally compact perfectly normal
spaces may all be paracompact*.

The starting model proof is adapted from the proof written by Claude (Anthropic's
AI model) under the direction of David R. MacIver.
This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

/-- The restricted Martin's axiom for a merging Souslin tree with the cardinal arithmetic
of the finite support iteration over the constructible model. -/
theorem exists_ctm_martinAxiomFor_merging :
    ∃ (N : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S),
      Merging S ∧ MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT) ∧ ¬ CHIn N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hS, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  have hmerge : Merging S := merging_of_internal hS hT hm
  obtain ⟨P, -, -, h⟩ := exists_martinAxiomFor_extension M hGCH hS hT
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hSN, hTN, hMA, hCH, hc, hp⟩ := h G hG
  exact ⟨M.extend P hG, S, hSN, hTN, hmerge, hMA, hCH, hc, hp⟩

/-- A tree extension with `𝔠 = 2^ℵ₁ = ℵ₂`, retaining the ground model, merging tree,
restricted axiom and generic branch as parameters. -/
theorem exists_merging_extension :
    ∃ (N : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)
      (G : Set ZFSet.{u}) (hG : IsGeneric (b3SouslinTreePoset S hS hT) G),
      Merging S ∧ MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT) ∧
      ContinuumEqAleph2In (N.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (N.extend _ hG).carrier := by
  obtain ⟨N, S, hS, hT, hm, hMA, -, hc, hp⟩ := exists_ctm_martinAxiomFor_merging.{u}
  let T := b3SouslinTreePoset S hS hT
  obtain ⟨G, hG, -⟩ := exists_generic N T T.one_mem_P
  refine ⟨N, S, hS, hT, G, hG, hm, hMA, ?_, (souslinTree_powerAleph1EqContinuumIn_iff
    N hS hT hG).mpr hp⟩
  unfold ContinuumEqAleph2In
  rw [souslinTree_powersetIn_omega_eq N hS hT hG,
    ccc_aleph2In_eq N T (b3SouslinTreePoset_hasCCC S hS hT) hG]
  have h := @souslinTree_hasInjectionIn_iff N S hS hT G hG
  exact ⟨(h aleph2In_mem (powersetIn_mem omega_mem)).mpr hc.1,
    (h (powersetIn_mem omega_mem) aleph2In_mem).mpr hc.2⟩

end TopologyByExample.Forcing.CoherentTree
