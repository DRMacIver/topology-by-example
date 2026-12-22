/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031

/-!
# The homotopy type of a private extension

Each leaf specialises to its original point. Moving all leaves back to
their original points at the final time of a homotopy therefore exhibits
projection onto the original space as a homotopy equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology

namespace TopologyByExample.PrivateExtension

open CWComplexes

/-- Projection and inclusion give mutually inverse maps up to homotopy. -/
def homotopyEquiv (X : Type*) [TopologicalSpace X] :
    ContinuousMap.HomotopyEquiv (PrivateExtension X) X where
  toFun := ⟨proj, continuous_proj⟩
  invFun := ⟨base, embedding.continuous⟩
  left_inv := by
    apply ContinuousMap.Homotopic.symm
    exact SpecializationContractions.homotopic_of_specializes fun z ↦
      specializes_iff_forall_open.mpr fun _ ho h ↦ expand_subset ho h
  right_inv := ⟨ContinuousMap.Homotopy.refl _⟩

variable {X : Type*} [TopologicalSpace X]

/-- The private extension preserves and reflects contractibility. -/
theorem contractible_iff : ContractibleSpace (PrivateExtension X) ↔ ContractibleSpace X :=
  contractibleSpace_iff_of_homotopyEquiv (homotopyEquiv X)

/-- Projection induces isomorphisms on all higher homotopy groups. -/
theorem aspherical_iff : AsphericalSpace (PrivateExtension X) ↔ AsphericalSpace X :=
  asphericalSpace_iff_of_homotopyEquiv (homotopyEquiv X)

/-- The private extension preserves and reflects torsion-freeness of all fundamental groups. -/
theorem torsionFreeFundamentalGroup_iff :
    TorsionFreeFundamentalGroupSpace (PrivateExtension X) ↔ TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (homotopyEquiv X)

/-- The private extension preserves and reflects vanishing of first integral homology. -/
theorem trivialFirstHomology_iff :
    TrivialFirstHomologySpace (PrivateExtension X) ↔ TrivialFirstHomologySpace X :=
  trivialFirstHomologySpace_iff_of_homotopyEquiv (homotopyEquiv X)

/-- The private extension preserves and reflects torsion-freeness of integral homology. -/
theorem torsionFreeHomology_iff :
    TorsionFreeHomologySpace (PrivateExtension X) ↔ TorsionFreeHomologySpace X :=
  torsionFreeHomologySpace_iff_of_homotopyEquiv (homotopyEquiv X)

/-- The private extension preserves and reflects integral acyclicity. -/
theorem acyclic_iff : AcyclicSpace (PrivateExtension X) ↔ AcyclicSpace X :=
  acyclicSpace_iff_of_homotopyEquiv (homotopyEquiv X)

/-- The private extension preserves and reflects rational acyclicity. -/
theorem rationallyAcyclic_iff :
    RationallyAcyclicSpace (PrivateExtension X) ↔ RationallyAcyclicSpace X :=
  rationallyAcyclicSpace_iff_of_homotopyEquiv (homotopyEquiv X)

/-- The private extension preserves and reflects finite generation of integral homology. -/
theorem finitelyGeneratedHomology_iff :
    FinitelyGeneratedHomologySpace (PrivateExtension X) ↔ FinitelyGeneratedHomologySpace X :=
  finitelyGeneratedHomologySpace_iff_of_homotopyEquiv (homotopyEquiv X)

/-- The fundamental groups at each point and its projection are isomorphic. -/
theorem finitelyGeneratedFundamentalGroup_iff :
    FinitelyGeneratedFundamentalGroupSpace (PrivateExtension X) ↔
      FinitelyGeneratedFundamentalGroupSpace X := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_⟩
    have := h.out (base x)
    let e := homotopyEquivFundamentalGroupMulEquiv (homotopyEquiv X) (base x)
    exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective
  · intro h
    refine ⟨fun z ↦ ?_⟩
    have := h.out (homotopyEquiv X z)
    let e := (homotopyEquivFundamentalGroupMulEquiv (homotopyEquiv X) z).symm
    exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

end TopologyByExample.PrivateExtension
