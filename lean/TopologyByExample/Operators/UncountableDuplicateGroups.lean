/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.UncountableDuplicate
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.PairLoops
import TopologyByExample.Theorems.RigidCountableHomotopy
import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Theorems.WedgeHomology

/-!
# Homotopy and quasicomponents of uncountable duplicates

Inclusion splits the projection. Thus fundamental groups and homology
of the original copy are both subgroups and quotients of those of the
duplicate, and based contractions of small loops project back.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UncountableDuplicate

variable {X : Type*} [TopologicalSpace X]

/-- Properties of the fundamental and integral homology groups descend to the base. -/
theorem group_reflections :
    (AbelianFundamentalGroupSpace (Space X) → AbelianFundamentalGroupSpace X) ∧
    (FiniteFundamentalGroupSpace (Space X) → FiniteFundamentalGroupSpace X) ∧
    (FinitelyGeneratedFundamentalGroupSpace (Space X) → FinitelyGeneratedFundamentalGroupSpace X) ∧
    (TorsionFreeFundamentalGroupSpace (Space X) → TorsionFreeFundamentalGroupSpace X) ∧
    (TrivialFirstHomologySpace (Space X) → TrivialFirstHomologySpace X) ∧
    (TorsionFreeHomologySpace (Space X) → TorsionFreeHomologySpace X) ∧
    (FinitelyGeneratedHomologySpace (Space X) → FinitelyGeneratedHomologySpace X) := by
  let i : C(X, Space X) := ⟨root, embedding.continuous⟩
  let r : C(Space X, X) := ⟨proj, continuous_proj⟩
  have h : Function.LeftInverse r i := fun _ ↦ rfl
  exact ⟨fun _ ↦ abelianFundamentalGroupSpace_of_retract i r h,
    finiteFundamentalGroupSpace_of_retract i r h,
    fun _ ↦ fgFundamentalGroup_of_retract i r h,
    fun _ ↦ torsionFreeFundamentalGroupSpace_of_retract i r h,
    trivialFirstHomology_of_retract i r h, torsionFreeHomology_of_retract i r h,
    fgHomology_of_retract i r h⟩

/-- Semilocal simple connectedness passes to the original copy. -/
theorem semiSimple (h : LocalHomotopy.SemiSimple (Space X)) : LocalHomotopy.SemiSimple X :=
  h.of_retract ⟨root, embedding.continuous⟩ ⟨proj, continuous_proj⟩ (fun _ ↦ rfl)

/-- Restrict clopen separators to the original copy. -/
theorem connectedQuasicomponents [ConnectedQuasicomponents (Space X)] :
    ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  have hn : root y ∉ connectedComponent (root x) := fun h ↦ hy
    (continuous_proj.image_connectedComponent_subset (root x) (mem_image_of_mem _ h))
  obtain ⟨s, hs, hx, hys⟩ := ConnectedQuasicomponents.out hn
  exact ⟨_, hs.preimage embedding.continuous, hx, hys⟩

end TopologyByExample.UncountableDuplicate
