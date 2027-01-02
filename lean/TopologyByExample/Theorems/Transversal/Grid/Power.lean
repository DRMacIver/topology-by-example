/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Grid.Large
public import TopologyByExample.Theorems.ClosedRayTopologies
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Transversal obstructions in powers of non-indiscrete spaces

This includes the Sierpiński cube and closed-ray powers, with no
Hausdorff hypothesis on the factors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Alpha.Transversal.Grid

open CardinalCharacteristics

variable {I : Type} {X : Type*} [TopologicalSpace X] [NontrivialTopology X]

/-- Every non-indiscrete factor gives both obstructions. -/
theorem failure_power (h : boundingNumber ≤ #I) :
    ¬FullTransversalDichotomy (I → X) ∧ ¬PartialTransversalDichotomy (I → X) := by
  obtain ⟨x, _⟩ := (show NontrivialTopology X from inferInstance).exists_not_inseparable
  have : Nonempty X := ⟨x⟩
  apply failure_pi (Y := fun _ : I ↦ X)
  have he : {i : I | NontrivialTopology X} = Set.univ := eq_univ_of_forall fun _ ↦ inferInstance
  rwa [he, mk_univ]

/-- The power of the Sierpiński space indexed by the subsets of the naturals. -/
theorem sierpinski :
    ¬FullTransversalDichotomy (Set ℕ → Prop) ∧ ¬PartialTransversalDichotomy (Set ℕ → Prop) :=
  failure_power (by simpa [mk_set, two_power_aleph0] using boundingNumber_le_continuum)

/-- The powers of a nontrivial closed-ray space indexed by a set of size continuum. -/
theorem closed_ray {A : Type} [LinearOrder A] [Nontrivial A] (hi : #I = 𝔠) :
    ¬FullTransversalDichotomy (I → WithUpperSet A) ∧
      ¬PartialTransversalDichotomy (I → WithUpperSet A) := by
  have : T0Space (WithUpperSet A) :=
    ⟨fun _ _ h ↦ le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.specializes')
      (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)⟩
  have : Nontrivial (WithUpperSet A) := WithUpperSet.toUpperSet.injective.nontrivial
  exact failure_power (boundingNumber_le_continuum.trans_eq hi.symm)

end TopologyByExample.Alpha.Transversal.Grid
