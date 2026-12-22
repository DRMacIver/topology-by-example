/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionLightHomotopy
public import TopologyByExample.Theorems.DispersionLightHomology
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.DispersionLightHomology
import all TopologyByExample.Theorems.CurveHomologyTransfer
import all TopologyByExample.Theorems.OrbitIntersections
import TopologyByExample.Theorems.QuotientDimensionOne
import TopologyByExample.Theorems.VectorQuotient

/-!
# Light factorisation over finite-dimensional spaces

In a finite-dimensional T₁ space a sufficiently large tuple of points
has neighbourhoods with empty common intersection. Thus a Vietoris limit
of connected constant pieces still has constant image. The Kolmogorov
quotient gives the homotopy and homology conclusions for R₀ spaces with
a countable dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.MonotoneLight

universe u

variable {X : Type*} [TopologicalSpace X] [FiniteDimensionalSpace X]

/-- In finite dimension, a set meeting only families of opens with the finite
intersection property is finite in a T₁ space. -/
theorem contacts_of_dimension [T1Space X] : CountableContacts X := by
  intro B _ he
  obtain ⟨n, hd⟩ := FiniteDimensionalSpace.out (X := X)
  suffices B.Finite from this.countable
  by_contra hi
  let e := Set.Infinite.natEmbedding B hi
  let p : Fin (n + 2) → B := fun i ↦ e i.val
  have hp : Injective (Subtype.val ∘ p) :=
    Subtype.val_injective.comp (e.injective.comp Fin.val_injective)
  obtain ⟨U, ho, hm, h⟩ := OrbitIntersections.dimension hd _ hp
  exact h (he (n + 1) U ho fun i ↦ ⟨_, (p i).property, hm i⟩)

/-- Maps from compact Hausdorff spaces to finite-dimensional T₁ spaces
have monotone–light factorisations through compact Hausdorff spaces. -/
theorem factorization_of_dimension [T1Space X] {A : Type u} [TopologicalSpace A]
    [CompactSpace A] [T2Space A] (f : C(A, X)) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : CompactSpace Y) (_ : T2Space Y)
      (p : C(A, Y)) (q : C(Y, X)), Surjective p ∧ HasConnectedFibers p ∧
      (∀ x, IsTotallyDisconnected (q ⁻¹' {x})) ∧ q.comp p = f :=
  factorization_of_contacts contacts_of_dimension f

variable [R0Space X] [HasCountableDispersionSet X]

open KolmogorovQuotient

/-- Countable dispersion and finite dimension imply asphericity under R₀. -/
theorem aspherical_of_dimension : AsphericalSpace X := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have := finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  have := hasCountableDispersionSet_of (X := X)
  exact asphericalSpace_iff.mp (aspherical_of_contacts contacts_of_dimension)

/-- Countable dispersion and finite dimension exclude fundamental group torsion under R₀. -/
theorem torsionFree_of_dimension : TorsionFreeFundamentalGroupSpace X := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have := finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  have := hasCountableDispersionSet_of (X := X)
  exact torsionFreeFundamentalGroupSpace_iff.mp (torsionFree_of_contacts contacts_of_dimension)

/-- Under R₀ and countable dispersion, finite dimension gives torsion-free integral
homology, vanishing above degree one. -/
theorem homology_of_dimension : CurveHomology.Conclusion X := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have := finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  have := hasCountableDispersionSet_of (X := X)
  exact KolmogorovQuotient.descend (homology_of_contacts contacts_of_dimension)

/-- All integral homology groups are torsion-free. -/
theorem dimension_homology_torsionFree : TorsionFreeHomologySpace X :=
  (homology_of_dimension (X := X)).1

/-- In the path connected case finite generation of the fundamental group
implies finite generation of total homology. -/
theorem dimension_homology_fg [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : FinitelyGeneratedHomologySpace X :=
  CurveRank.fg_homology_of_higher (homology_of_dimension (X := X)).2

/-- In the nonempty path connected case trivial first homology implies acyclicity. -/
theorem dimension_acyclic [PathPreconnectedSpace X] [TrivialFirstHomologySpace X]
    (hne : ¬IsEmpty X) : AcyclicSpace X :=
  acyclic_of_conclusion hne homology_of_dimension

end TopologyByExample.MonotoneLight
