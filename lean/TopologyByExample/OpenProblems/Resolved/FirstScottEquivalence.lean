/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ScottComparisons
import TopologyByExample.Theorems.CoherentLocalScottBaire
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.SecondScottSobriety
import TopologyByExample.Theorems.IrreducibleBaire
import TopologyByExample.Theorems.ScottClosedSubspace

/-!
# The first-countable Scott dcpo questions

A negative answer to Zhengmao He's Problem 4.6 (arXiv:2612.04077) would
give a non-Baire counterexample. Take an irreducible closed set without
a generic point and add a discrete summand to obtain a noncompact example.
Conversely, adjoining an isolated greatest point makes the space Baire.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FirstScottEquivalence

open DomainProfiles

private theorem nonBaire_profile (X : Type) [TopologicalSpace X] [DSpace X]
    [ScottTopologySpace X] [FirstCountableTopology X] [LocallyCompactSpace X]
    (hn : ¬ CompactSpace X) (hb : ¬ BaireSpace X) :
    DomainProfile00001000100101000000100 := by
  have ns : ¬ SoberSpace X := fun _ ↦ hb baireSpace_of_locallyCompact_of_sober
  have n₂ : ¬ SecondCountableTopology X := fun _ ↦ ns SecondScott.soberSpace
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  refine ⟨X, inferInstance, DSpace.t0, inferInstance, inferInstance, hn, inferInstance,
    fun _ ↦ hb CoherentScott.baireSpace, inferInstance, hb, ?_, fun _ ↦ n₂ inferInstance, n₂,
    fun _ ↦ hb baireSpace_of_locallyCompact_of_wellFiltered, ns⟩
  intro _
  have : AlexandrovDiscrete X := alexandrovDiscrete_of_tdSpace_of_scott
  have : BSpace X := bSpace_of_alexandrovDiscrete
  have : CSpace X := cSpace_of_bSpace
  exact ns soberSpace_of_cSpace_of_dSpace

/-- A counterexample to sobriety gives the noncompact, non-Baire profile TBE-OP-6120. -/
theorem of_not_sober {X : Type} [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [FirstCountableTopology X] [LocallyCompactSpace X] (hs : ¬ SoberSpace X) :
    DomainProfile00001000100101000000100 := by
  rw [soberSpace_iff_baireSpace_of_irreducible_closed] at hs
  push Not at hs
  obtain ⟨A, _, ha, hb⟩ := hs
  have : DSpace A := ScottClosed.dSpace ha
  have : ScottTopologySpace A := ScottClosed.scottTopologySpace ha
  have : LocallyCompactSpace A := ha.locallyCompactSpace
  have : DSpace ℕ := dSpace_of_t1Space
  have : BSpace ℕ := bSpace_of_alexandrovDiscrete
  have : CSpace ℕ := cSpace_of_bSpace
  have : ScottTopologySpace ℕ := scottTopologySpace_of_cSpace_of_dSpace
  apply nonBaire_profile (A ⊕ ℕ)
  · intro _
    exact not_compactSpace_iff.mpr (inferInstance : NoncompactSpace ℕ)
      (IsClosedEmbedding.inr (X := A)).compactSpace
  · exact fun _ ↦ hb (IsOpenEmbedding.inl (Y := ℕ)).baireSpace

/-- TBE-OP-6121 and TBE-OP-6120 are equivalent. This leaves the existence
of a first-countable locally compact nonsober Scott dcpo undecided. -/
theorem op6121_iff_op6120 :
    DomainProfile00001000100101000000101 ↔ DomainProfile00001000100101000000100 := by
  refine ⟨?_, ScottComparisons.baireFirstCountable⟩
  rintro ⟨X, _, _, _, _, _, _, _, _, _, _, _, _, _, hs⟩
  exact of_not_sober hs

end TopologyByExample.OpenProblems.Resolved.FirstScottEquivalence
