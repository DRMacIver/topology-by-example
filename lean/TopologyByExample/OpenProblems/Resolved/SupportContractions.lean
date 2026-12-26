/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import Mathlib.Topology.Separation.CompletelyRegular
import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.WeakSphere
import TopologyByExample.Theorems.SupportHomotopy

/-!
# An ultranormal, weakly contractible space without contractible neighbourhoods at a point

Use the finite support extension of a convergent sequence with its limit.
All sphere maps are nullhomotopic but the inclusion of any neighbourhood
of the original limit point fails to be nullhomotopic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved

private theorem ultranormal_of_common_specializations (X : Type) [TopologicalSpace X]
    [UltraconnectedSpace X] : UltranormalSpace X := by
  constructor
  intro A B ha hb hd
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, hA⟩
  · exact ⟨∅, isClopen_empty, Subset.rfl, fun _ _ ↦ notMem_empty _⟩
  refine ⟨univ, isClopen_univ, subset_univ _, fun b hB _ ↦ ?_⟩
  obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty a b
  exact disjoint_left.mp hd
    (closure_minimal (singleton_subset_iff.mpr hA) ha hz)
    (closure_minimal (singleton_subset_iff.mpr hB) hb hz')

/-- The finite support extension of a convergent sequence witnesses TBE-OP-11451. -/
theorem op11451 : FrontierMined.RankedTriple0784 := by
  have ha : AcyclicSpace (FiniteSupportExtension (OnePoint ℕ)) :=
    LocalHomotopy.acyclic_of_weak FiniteSupportExtension.weakContractible
  refine ⟨FiniteSupportExtension (OnePoint ℕ), inferInstance,
    CWComplexes.acyclic_finitelyGeneratedHomology, ultranormal_of_common_specializations _,
    fun h ↦ ?_⟩
  have := FiniteSupportExtension.discrete_of_semiContractible (LocalHomotopy.semi_of_weak h)
  have : Finite (OnePoint ℕ) := finite_of_compact_of_discrete
  exact infinite_univ (toFinite (univ : Set (OnePoint ℕ)))

end TopologyByExample.OpenProblems.Resolved
