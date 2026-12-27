/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologyIsoLocal
public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Homological fibre criterion for finite orders

For a map to a finite order with its upper-set topology, it suffices
that inverse images of principal open sets be acyclic. Remove a minimal
element and apply the Mayer–Vietoris comparison to its principal open
set and its complement as a point. The latter open set and the overlap
inherit the same hypothesis and have smaller cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.HomologyIso

open Set CategoryTheory McCord

universe u

variable {X P : Type u} [TopologicalSpace X] [TopologicalSpace P]
    (f : C(X, P))

variable (R : Type) [CommRing R]

/-- Homology equivalence is the quasi-isomorphism condition on the
concrete singular chain map. -/
theorem iff_quasiIso : HomologyIso R f ↔ QuasiIso (concreteSingularChainMap R f) := by
  rw [quasiIso_concreteSingularChainMap_iff]
  exact forall_congr' fun n ↦ (ConcreteCategory.isIso_iff_bijective _).symm

variable [PartialOrder P] [Topology.IsUpperSet P] [Finite P]

/-- A map to a finite upper-set space induces isomorphisms on singular
homology if its inverse images of principal upper sets are acyclic. -/
theorem of_principal (h : ∀ p, AcyclicSpace (f ⁻¹' Ici p)) : HomologyIso R f := by
  apply (iff_quasiIso f R).mpr
  apply quasiIso_of_principalOpen
  intro p
  have := h p
  have := FinitePoset.contractibleSpace_Ici p
  have := CWComplexes.contractible_acyclic (X := Ici p)
  exact (iff_quasiIso _ R).mp (of_acyclic R _)

end TopologyByExample.HomologyIso
