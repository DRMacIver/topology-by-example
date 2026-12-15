/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems

/-!
# Large sequentially compact spaces of countable tightness under diamond

The terminal-fibre construction settles the positive side of TBE-OP-4844.
The profile calculations are separate corollaries in StudyCertificates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.LargeSequentialProfiles

open CompactHausdorff FrontierMined OrdinalCombinatorics

private theorem small {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [PerfectlyNormalSpace X] : CardinalityAtMostContinuum X := by
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum

/-- Opposing implications for TBE-OP-4844, triple 7 in the compact monograph. -/
theorem split :
    (Diamond → ChFrontier43NotCardLeCAndSeqCompactAndHsep) ∧
    (SetTheory.MartinsAxiomKappa (aleph 1) → ¬ ChFrontier43NotCardLeCAndSeqCompactAndHsep) := by
  constructor
  · intro h
    obtain ⟨X, t, hc, ht, _, hh, _, hq, hb⟩ := Fedorchuk.exists_large_seqCompact h
    exact ⟨X, t, hc, ht, hb, hq, hh⟩
  · rintro h ⟨X, _, _, _, hb, _, _⟩
    have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) h
    exact hb small

end TopologyByExample.OpenProblems.Solutions.LargeSequentialProfiles
