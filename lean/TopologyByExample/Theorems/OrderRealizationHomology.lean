/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologyIsoPrincipal
public import TopologyByExample.Theorems.OrderRealizationMap
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Acyclic lower fibres and homology of order complexes

An order and its opposite have the same chains up to reversal. The
barycentric homeomorphism commutes with realization of monotone maps.
Use the greatest-vertex comparison on the opposite orders to transfer
the homological fibre criterion to inverse images of lower ideals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.McCord.Realization

open Topology Set CategoryTheory FinitePoset

universe u

variable {P Q : Type u} [PartialOrder P] [PartialOrder Q]

/-- A monotone map as a map of the associated upper-set spaces. -/
def upperMap (f : P →o Q) : C(WithUpperSet P, WithUpperSet Q) :=
  ⟨fun x ↦ WithUpperSet.toUpperSet (f (WithUpperSet.ofUpperSet x)),
    Topology.IsUpperSet.monotone_iff_continuous.mp (fun _ _ h ↦ f.monotone h)⟩

variable [Fintype P] [Fintype Q]

/-- Reversing the order leaves the order complex unchanged. -/
def reverseOrder (P : Type u) [PartialOrder P] [Fintype P] : Realization P ≃ₜ Realization Pᵒᵈ :=
  congr (Equiv.refl _) fun _ _ ↦ or_comm

theorem reverseOrder_map (f : P →o Q) :
    (reverseOrder Q).toContinuousMap.comp (map f) =
      (map f.dual).comp (reverseOrder P).toContinuousMap := rfl

/-- McCord's map acts by an isomorphism on homology in each degree. -/
theorem homologyIso_comparison (R : Type) [CommRing R] :
    HomologyIso R (comparison (α := P)) := fun n ↦
  (ConcreteCategory.isIso_iff_bijective _).mp (isIso_singularHomologyMap_comparison R n)

omit [Fintype P] in
/-- An integral acyclicity test for the opposite order with the upper-set topology. -/
theorem acyclic_dual_iff [Finite P] [TopologicalSpace P] [Topology.IsUpperSet P] :
    AcyclicSpace (WithUpperSet Pᵒᵈ) ↔ AcyclicSpace P := by
  let : Fintype P := Fintype.ofFinite P
  exact (weakComparison.acyclicSpace_iff.symm.trans
    (Homeomorph.acyclicSpace_iff (reverseOrder P)).symm).trans
      (weakComparison.acyclicSpace_iff.trans
        (Homeomorph.acyclicSpace_iff Topology.IsUpperSet.WithUpperSetHomeomorph))

/-- A homology equivalence of upper-set spaces induces one of order complexes. -/
theorem homologyIso_map {R : Type} [CommRing R] (f : P →o Q)
    (h : HomologyIso R (upperMap f)) : HomologyIso R (map f) := by
  have e : comparison.comp (map f) = (upperMap f).comp comparison :=
    ContinuousMap.ext fun w ↦ congrArg WithUpperSet.toUpperSet (greatestVertex_map f w)
  apply (homologyIso_comparison R).cancel_left
  rw [e]
  exact h.comp (homologyIso_comparison R)

/-- If all inverse images of principal lower sets are acyclic, the map of
order complexes induces isomorphisms with every constant coefficient ring. -/
theorem homologyIso_of_lower [TopologicalSpace P] [Topology.IsUpperSet P]
    (f : P →o Q) (R : Type) [CommRing R]
    (h : ∀ y, AcyclicSpace (f ⁻¹' Iic y)) : HomologyIso R (map f) := by
  apply (HomologyIso.homeomorph R (reverseOrder Q)).cancel_left
  rw [reverseOrder_map]
  refine HomologyIso.comp (homologyIso_map _ ?_) (HomologyIso.homeomorph R (reverseOrder P))
  let : PartialOrder (WithUpperSet Qᵒᵈ) := inferInstanceAs (PartialOrder Qᵒᵈ)
  let : Finite (WithUpperSet Qᵒᵈ) := inferInstanceAs (Finite Qᵒᵈ)
  apply HomologyIso.of_principal
  intro y
  let p := OrderDual.ofDual (WithUpperSet.ofUpperSet y)
  let A := f ⁻¹' Iic p
  let B := upperMap f.dual ⁻¹' Ici y
  let : PartialOrder (WithUpperSet Pᵒᵈ) := inferInstanceAs (PartialOrder Pᵒᵈ)
  let : PartialOrder (WithUpperSet (↥A)ᵒᵈ) := inferInstanceAs (PartialOrder (↥A)ᵒᵈ)
  let e : WithUpperSet (↥A)ᵒᵈ ≃o ↥B := ⟨Equiv.refl _, Iff.rfl⟩
  exact (Homeomorph.acyclicSpace_iff (homeomorphOfOrderIso e)).mp (acyclic_dual_iff.mpr (h p))

end TopologyByExample.McCord.Realization
