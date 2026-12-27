/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DirectedSpecializationHomotopy
public import TopologyByExample.Theorems.SparseTwin058
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# Contractibility from hyperconnectedness and specialisation

In a hyperconnected Alexandrov space any two smallest neighbourhoods
meet. In a separable hyperconnected P-space, countable intersections
suffice to obtain the same conclusion on a dense set. Thus the former
spaces are weakly contractible when nonempty, and the latter admit
contractions on all subspaces with nonempty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HyperconnectedSpecialization

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [PreirreducibleSpace X]

section Alexandrov

variable [AlexandrovDiscrete X]

/-- In a hyperconnected Alexandrov space any two points have a common generisation. -/
theorem directed_of_alexandrov (x y : X) : ∃ z, z ⤳ x ∧ z ⤳ y := by
  have ho (a : X) : IsOpen {z | z ⤳ a} :=
    isOpen_iff_forall_specializes.mpr fun _ _ h h' ↦ h.trans h'
  exact nonempty_preirreducible_inter (ho x) (ho y) ⟨x, specializes_rfl⟩ ⟨y, specializes_rfl⟩

/-- Maps from separable sources to nonempty hyperconnected Alexandrov
spaces are nullhomotopic. -/
theorem nullhomotopic_of_alexandrov [Nonempty X] [SeparableSpace Y] (f : C(Y, X)) :
    f.Nullhomotopic :=
  DirectedSpecialization.nullhomotopic_of_separable directed_of_alexandrov f

/-- Every nonempty hyperconnected Alexandrov space is weakly contractible. -/
theorem weakContractible_of_alexandrov [Nonempty X] : LocalHomotopy.WeakContractible X :=
  DirectedSpecialization.weakContractible directed_of_alexandrov

/-- Every neighbourhood in a hyperconnected Alexandrov space is weakly contractible. -/
theorem weakContractible_of_alexandrov_interior {S : Set X} (hs : (interior S).Nonempty) :
    LocalHomotopy.WeakContractible S :=
  DirectedSpecialization.weakContractible_of_interior directed_of_alexandrov hs

end Alexandrov

section Separable

variable [PSpace X] [SeparableSpace X]

/-- Any two points of a separable hyperconnected P-space have a common generisation. -/
theorem directed_of_pSpace (x y : X) : ∃ z, z ⤳ x ∧ z ⤳ y := by
  obtain ⟨D, hd, hdense⟩ := (inferInstance : SeparableSpace X).exists_countable_dense
  obtain ⟨U, hu, hx, -, hs⟩ := PSpace.exists_isOpen_specializes hd isOpen_univ (mem_univ x)
  obtain ⟨V, hv, hy, -, ht⟩ := PSpace.exists_isOpen_specializes hd isOpen_univ (mem_univ y)
  obtain ⟨z, ⟨hz, hz'⟩, hd'⟩ := dense_iff_inter_open.mp hdense _ (hu.inter hv)
    (nonempty_preirreducible_inter hu hv ⟨x, hx⟩ ⟨y, hy⟩)
  exact ⟨z, hs z hd' hz, ht z hd' hz'⟩

/-- A nonempty separable hyperconnected P-space is contractible. -/
theorem contractible_of_pSpace [Nonempty X] : ContractibleSpace X :=
  DirectedSpecialization.contractible directed_of_pSpace

/-- In a separable hyperconnected P-space every subspace with nonempty
interior is contractible. -/
theorem contractible_of_pSpace_interior {S : Set X} (hs : (interior S).Nonempty) :
    ContractibleSpace S :=
  DirectedSpecialization.contractible_of_interior directed_of_pSpace hs

/-- A separable hyperconnected P-space has a basis of contractible open sets. -/
theorem localContractible_of_pSpace : LocalHomotopy.LocalContractible X :=
  DirectedSpecialization.localContractible directed_of_pSpace

end Separable

end TopologyByExample.HyperconnectedSpecialization
