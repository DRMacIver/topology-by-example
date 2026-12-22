/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DescendingSpecializations
public import TopologyByExample.Theorems.FinitePathContractions
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.ForbiddenTriples.Games
import all TopologyByExample.Theorems.CollectionwisePairs
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Closed points and finite path images

Two distinct closed specialisations of a point cannot have disjoint neighbourhoods.
This gives uniqueness in pseudonormal and collectionwise Hausdorff spaces. For
existence we use either countable metacompactness with T₀ and no converging
injection, or the D-space property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FinitePathContractions

variable {X : Type*} [TopologicalSpace X]

private theorem uniqueClosed
    (hex : ∀ x : X, ∃ p, IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X))
    (hsep : ∀ ⦃a b : X⦄, IsClosed ({a} : Set X) → IsClosed ({b} : Set X) → a ≠ b →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ b ∈ V ∧ Disjoint U V)
    (x : X) : ∃! p, IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X) := by
  obtain ⟨p, hp, hx⟩ := hex x
  refine ⟨p, ⟨hp, hx⟩, ?_⟩
  rintro q ⟨hq, hy⟩
  by_contra hne
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := hsep hq hp hne
  exact disjoint_left.mp huv ((specializes_iff_mem_closure.mpr hy).mem_open hu hU)
    ((specializes_iff_mem_closure.mpr hx).mem_open hv hV)

private theorem uniquePseudo [PseudonormalSpace X]
    (hex : ∀ x : X, ∃ p, IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X)) :
    ∀ x : X, ∃! p, IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X) := by
  refine uniqueClosed hex fun {a b} ha hb hne ↦ ?_
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := PseudonormalSpace.out (countable_singleton a)
    ha hb (disjoint_singleton.mpr hne)
  exact ⟨U, V, hu, hv, hU rfl, hV rfl, huv⟩

private theorem uniqueCollectionwise [CollectionwiseHausdorffSpace X]
    (hex : ∀ x : X, ∃ p, IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X)) :
    ∀ x : X, ∃! p, IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X) :=
  uniqueClosed hex fun {_ _} ha hb ↦ CollectionwiseHausdorffSpace.separate ha hb

section CountablyMetacompact

variable [T0Space X] [CountablyMetacompactSpace X] (h : ¬ HasNontrivialConvergentSequence X)
include h

/-- Fundamental groups are finite in the pseudonormal case. -/
theorem finite_of_pseudonormal [PseudonormalSpace X] : FiniteFundamentalGroupSpace X :=
  finiteFundamentalGroup (uniquePseudo (closedPoint_of_countablyMetacompact_noSequence h)) h

/-- Fundamental groups are torsion-free in the pseudonormal case. -/
theorem torsionFree_of_pseudonormal [PseudonormalSpace X] : TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup (uniquePseudo (closedPoint_of_countablyMetacompact_noSequence h)) h

/-- Higher homotopy groups vanish in the pseudonormal case. -/
theorem aspherical_of_pseudonormal [PseudonormalSpace X] : AsphericalSpace X :=
  aspherical (uniquePseudo (closedPoint_of_countablyMetacompact_noSequence h)) h

/-- Fundamental groups are finite in the collectionwise Hausdorff case. -/
theorem finite_of_collectionwise [CollectionwiseHausdorffSpace X] : FiniteFundamentalGroupSpace X :=
  finiteFundamentalGroup (uniqueCollectionwise (closedPoint_of_countablyMetacompact_noSequence h)) h

/-- Fundamental groups are torsion-free in the collectionwise Hausdorff case. -/
theorem torsionFree_of_collectionwise [CollectionwiseHausdorffSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup
    (uniqueCollectionwise (closedPoint_of_countablyMetacompact_noSequence h)) h

/-- Higher homotopy groups vanish in the collectionwise Hausdorff case. -/
theorem aspherical_of_collectionwise [CollectionwiseHausdorffSpace X] : AsphericalSpace X :=
  aspherical (uniqueCollectionwise (closedPoint_of_countablyMetacompact_noSequence h)) h

end CountablyMetacompact

section DSpace

variable (hd : VanDouwenDSpace X) (h : ¬ HasNontrivialConvergentSequence X)
include hd h

/-- Pseudonormal D-spaces have finite fundamental groups in the absence of converging injections. -/
theorem finite_of_dSpace_pseudonormal [PseudonormalSpace X] : FiniteFundamentalGroupSpace X :=
  finiteFundamentalGroup (uniquePseudo (ForbiddenTriples.closed_specialization X hd)) h

/-- Pseudonormal D-spaces have torsion-free fundamental groups under the same hypothesis. -/
theorem torsionFree_of_dSpace_pseudonormal [PseudonormalSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup (uniquePseudo (ForbiddenTriples.closed_specialization X hd)) h

/-- Higher homotopy groups vanish for these pseudonormal D-spaces. -/
theorem aspherical_of_dSpace_pseudonormal [PseudonormalSpace X] : AsphericalSpace X :=
  aspherical (uniquePseudo (ForbiddenTriples.closed_specialization X hd)) h

/-- Collectionwise Hausdorff D-spaces have finite fundamental groups in this setting. -/
theorem finite_of_dSpace_collectionwise [CollectionwiseHausdorffSpace X] :
    FiniteFundamentalGroupSpace X :=
  finiteFundamentalGroup (uniqueCollectionwise (ForbiddenTriples.closed_specialization X hd)) h

/-- Collectionwise Hausdorff D-spaces have torsion-free fundamental groups in this setting. -/
theorem torsionFree_of_dSpace_collectionwise [CollectionwiseHausdorffSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup (uniqueCollectionwise (ForbiddenTriples.closed_specialization X hd)) h

/-- Higher homotopy groups vanish for these collectionwise Hausdorff D-spaces. -/
theorem aspherical_of_dSpace_collectionwise [CollectionwiseHausdorffSpace X] :
    AsphericalSpace X :=
  aspherical (uniqueCollectionwise (ForbiddenTriples.closed_specialization X hd)) h

end DSpace

end TopologyByExample.FinitePathContractions
