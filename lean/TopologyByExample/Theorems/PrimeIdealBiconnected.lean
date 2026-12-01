/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Theorems.ComplementTopologyDispersion
public import Mathlib.RingTheory.Ideal.Norm.AbsNorm

/-!
# Connected partitions of the prime ideal topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.PrimeIdealTopology

/-- The spectrum of the integers is infinite. -/
theorem infinite_spectrum : Infinite (PrimeSpectrum ℤ) := by
  apply not_finite_iff_infinite.mp
  intro h
  let := h
  let := isEmpty_of_scatteredSpace_of_not_hasIsolatedPoint not_hasIsolatedPoint
  exact isEmptyElim generic

/-- Every nonempty open set in the spectrum of the integers has finite complement. -/
theorem finite_complement_of_isOpen {U : Set (PrimeSpectrum ℤ)} (hU : IsOpen U)
    (hne : U.Nonempty) : Uᶜ.Finite := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨_, ⟨n, rfl⟩, hn, hsub⟩ :=
    PrimeSpectrum.isTopologicalBasis_basic_opens.isOpen_iff.mp hU x hx
  have hn0 : n ≠ 0 := by
    intro h
    subst n
    simp at hn
  have hfin : {p : PrimeSpectrum ℤ | n ∈ p.asIdeal}.Finite :=
    (Ring.HasFiniteQuotients.finite_setOfPred_mem n hn0).preimage
      (f := PrimeSpectrum.asIdeal) (fun a _ b _ h ↦ PrimeSpectrum.ext h)
  apply hfin.subset
  intro p hp
  by_contra hnp
  exact hp (hsub hnp)

/-- The prime ideal topology is not biconnected. -/
theorem not_biconnected : ¬ BiconnectedSpace (PrimeSpectrum ℤ) := by
  let := infinite_spectrum
  exact not_biconnected_of_finite_complements fun _ hU hne ↦
    finite_complement_of_isOpen hU hne

end TopologyByExample.PrimeIdealTopology
