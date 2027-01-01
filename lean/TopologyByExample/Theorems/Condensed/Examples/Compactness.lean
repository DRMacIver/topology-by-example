/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Examples.Recovery
public import TopologyByExample.Theorems.CompactTests.CompactnessExamples
public import TopologyByExample.Theorems.Condensed.Compactness

/-!
# Compactness of four ordinary condensed sets

Cantor space represents a compact and quasicompact condensed set. The comparison
isomorphism preserves both properties for any marking, even a single mark which destroys
Hausdorffness. The one-point compactification of the rationals fails both
categorical properties because it is weak Hausdorff and non-Hausdorff.
Fortissimo also fails both, since its discrete copy is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory TopologicalSpace

namespace TopologyByExample.CondensedTopology.Ordinary

universe u

/-- Cantor space is compact Hausdorff and gives a compact and quasicompact condensed set. -/
theorem cantor_compactness :
    CompactSpace (ℕ → Bool) ∧ T2Space (ℕ → Bool) ∧
      IsFinitelyPresentable.{1} (obj (ℕ → Bool)) ∧ Quasicompact (obj (ℕ → Bool)) :=
  ⟨inferInstance, inferInstance, isFinitelyPresentable_obj _, quasicompact_obj _⟩

/-- Marking any subset of a compact metrizable space preserves both categorical
compactness properties. -/
theorem marked_compactness {X : Type u} [TopologicalSpace X] [MetrizableSpace X]
    [CompactSpace X] (A : Set X) :
    IsFinitelyPresentable.{u + 1} (obj (MarkedCoarsening A)) ∧
      Quasicompact (obj (MarkedCoarsening A)) := by
  have := isFinitelyPresentable_obj X
  exact ⟨isCardinalPresentable_of_iso (markedIso A) _, (quasicompact_obj X).of_iso (markedIso A)⟩

/-- A single mark suffices to lose Hausdorffness without losing either categorical
compactness property. -/
theorem oneMarkCantor_compactness (p : ℕ → Bool) :
    CompactSpace (MarkedCoarsening {p}) ∧ T1Space (MarkedCoarsening {p}) ∧
      ¬ T2Space (MarkedCoarsening {p}) ∧
      IsFinitelyPresentable.{1} (obj (MarkedCoarsening {p})) ∧
      Quasicompact (obj (MarkedCoarsening {p})) := by
  obtain ⟨hc, ht, hn⟩ := markedCantor_topology (Set.singleton_nonempty p)
  exact ⟨hc, ht, hn, marked_compactness {p}⟩

/-- The one-point compactification of the rationals is compact T₁ and non-Hausdorff.
Its condensation fails both compactness properties. -/
theorem onePointRat_compactness :
    CompactSpace (OnePoint ℚ) ∧ T1Space (OnePoint ℚ) ∧ ¬ T2Space (OnePoint ℚ) ∧
      ¬ IsFinitelyPresentable.{1} (obj (OnePoint ℚ)) ∧ ¬ Quasicompact (obj (OnePoint ℚ)) := by
  obtain ⟨hc, ht, hn, hw⟩ := onePointRat_topology
  have hq : ¬ Quasicompact (obj (OnePoint ℚ)) := fun h ↦ hn h.compactSpace_t2Space.2
  exact ⟨hc, ht, hn, fun _ ↦ hq quasicompact_of_isFinitelyPresentable, hq⟩

/-- The infinite discrete copy of Fortissimo precludes both compactness properties. -/
theorem fortissimo_compactness :
    ¬ CompactSpace (Fortissimo ℝ) ∧ T2Space (Fortissimo ℝ) ∧
      ¬ IsFinitelyPresentable.{1} (obj (Fortissimo ℝ)) ∧ ¬ Quasicompact (obj (Fortissimo ℝ)) := by
  have hq : ¬ Quasicompact (obj (Fortissimo ℝ)) := by
    intro h
    have : KCSpace (WithDiscreteTopology (Fortissimo ℝ)) := kcSpace_of_t2Space
    have : WeakHausdorffSpace (WithDiscreteTopology (Fortissimo ℝ)) := weakHausdorff_of_kc
    have := (h.of_iso fortissimoIso.symm).compactSpace_t2Space.1
    have : Finite (WithDiscreteTopology (Fortissimo ℝ)) := finite_of_compact_of_discrete
    exact not_finite (WithDiscreteTopology (Fortissimo ℝ))
  exact ⟨fortissimo_topology.1, fortissimo_topology.2,
    fun _ ↦ hq quasicompact_of_isFinitelyPresentable, hq⟩

/-- Among compact non-Hausdorff T₁ spaces both categorical compactness conditions
can hold together or fail together. -/
theorem compact_t1_contrast :
    (∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T1Space X ∧ ¬ T2Space X ∧
      IsFinitelyPresentable.{1} (obj X) ∧ Quasicompact (obj X)) ∧
    (∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T1Space Y ∧ ¬ T2Space Y ∧
      ¬ IsFinitelyPresentable.{1} (obj Y) ∧ ¬ Quasicompact (obj Y)) :=
  ⟨⟨_, _, oneMarkCantor_compactness fun _ ↦ false⟩, ⟨_, _, onePointRat_compactness⟩⟩

end TopologyByExample.CondensedTopology.Ordinary
