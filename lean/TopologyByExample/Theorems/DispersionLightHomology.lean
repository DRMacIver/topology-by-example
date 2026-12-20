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

Over a T₁ space with countable contact sets and a countable dispersion set,
the middle space of the factorisation of a compact Hausdorff test map
has dimension at most one. This gives the compact test for integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.MonotoneLight

variable {X : Type*} [TopologicalSpace X]

/-- Integral homology is torsion-free and vanishes above degree one. -/
theorem homology_of_contacts [T1Space X] [HasCountableDispersionSet X]
    (hc : CountableContacts X) : CurveHomology.Conclusion X := by
  apply CurveHomology.of_compact_test
  intro A _ _ _ _ f
  obtain ⟨Y, t, hk, ht, p, q, -, -, hl, he⟩ := factorization_of_contacts hc f
  exact ⟨Y, t, ht, dimension q hl, p, q, he⟩

private theorem acyclic_of_conclusion [PathPreconnectedSpace X] [TrivialFirstHomologySpace X]
    (hne : ¬IsEmpty X) (h : CurveHomology.Conclusion X) : AcyclicSpace X := by
  have := not_isEmpty_iff.mp hne
  refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
  match n with
  | 0 => omega
  | 1 => exact TrivialFirstHomologySpace.out
  | k + 2 => exact h.2 k

section HereditarilyParacompact

variable [HereditarilyParacompactSpace X] [T1Space X] [HasCountableDispersionSet X]

/-- Integral homology is torsion-free and vanishes above degree one. -/
theorem homology_of_dispersion : CurveHomology.Conclusion X :=
  homology_of_contacts contacts_of_dispersion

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
    (hne : ¬IsEmpty X) : AcyclicSpace X :=
  acyclic_of_conclusion hne homology_of_dispersion

end HereditarilyParacompact

variable [LocallyHausdorffSpace X] [HasCountableDispersionSet X]

/-- Under local Hausdorffness and countable dispersion, integral homology is
torsion-free and vanishes above degree one. -/
theorem homology_of_locallyHausdorff : CurveHomology.Conclusion X := by
  have := LocallyHausdorffSpace.t1 (X := X)
  exact homology_of_contacts contacts_of_locallyHausdorff

/-- Under local Hausdorffness and countable dispersion all homology groups
are torsion-free. -/
theorem locallyHausdorff_homology_torsionFree : TorsionFreeHomologySpace X :=
  (homology_of_locallyHausdorff (X := X)).1

/-- Under local Hausdorffness and countable dispersion, path connectedness and
a finitely generated fundamental group suffice for finite generation of homology. -/
theorem locallyHausdorff_homology_fg [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : FinitelyGeneratedHomologySpace X :=
  CurveRank.fg_homology_of_higher (homology_of_locallyHausdorff (X := X)).2

/-- Under local Hausdorffness and countable dispersion, trivial first homology
implies acyclicity in a nonempty path connected space. -/
theorem locallyHausdorff_acyclic [PathPreconnectedSpace X] [TrivialFirstHomologySpace X]
    (hne : ¬IsEmpty X) : AcyclicSpace X :=
  acyclic_of_conclusion hne homology_of_locallyHausdorff

end TopologyByExample.MonotoneLight
