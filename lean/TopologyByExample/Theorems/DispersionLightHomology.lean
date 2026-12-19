/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionLightFactor
public import TopologyByExample.Theorems.DispersionLightDimension
public import TopologyByExample.Theorems.CurveRankCyclic

/-!
# Singular homology from a light factorisation

Over a hereditarily paracompact T₁ space with a countable dispersion set,
the middle space of the factorisation of a compact Hausdorff test map
has dimension at most one. This gives the compact test for integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.MonotoneLight

variable {X : Type*} [TopologicalSpace X] [HereditarilyParacompactSpace X]
  [T1Space X] [HasCountableDispersionSet X]

/-- Integral homology is torsion-free and vanishes above degree one. -/
theorem homology_of_dispersion : CurveHomology.Conclusion X := by
  apply CurveHomology.of_compact_test
  intro A _ _ _ _ f
  obtain ⟨Y, t, hk, ht, p, q, -, -, hl, he⟩ := factorization_of_dispersion f
  exact ⟨Y, t, ht, dimension q hl, p, q, he⟩

/-- All integral homology groups are torsion-free. -/
theorem homology_torsionFree : TorsionFreeHomologySpace X :=
  (homology_of_dispersion (X := X)).1

/-- Finite generation of the fundamental group gives finite generation of homology
when the space is path connected. -/
theorem homology_fg [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X] :
    FinitelyGeneratedHomologySpace X :=
  CurveRank.fg_homology_of_higher (homology_of_dispersion (X := X)).2

/-- A nonempty path connected space under these hypotheses is acyclic whenever
its first integral homology vanishes. -/
theorem acyclic [PathPreconnectedSpace X] [TrivialFirstHomologySpace X]
    (hne : ¬IsEmpty X) : AcyclicSpace X := by
  have := not_isEmpty_iff.mp hne
  refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
  match n with
  | 0 => omega
  | 1 => exact TrivialFirstHomologySpace.out
  | k + 2 => exact (homology_of_dispersion (X := X)).2 k

end TopologyByExample.MonotoneLight
