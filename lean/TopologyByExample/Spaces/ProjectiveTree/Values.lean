/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveTree.Example
public import TopologyByExample.Theorems.CompactOmegaResolvable

/-!
# Further properties of the interval-coloured Souslin tree

The open colour projection yields countably many disjoint dense
subsets. On the other hand, its individual fibres are zero sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Cardinal hiding univ

namespace Data

variable {Y : Type} (D : Data Y) [TopologicalSpace Y]

/-- The marker coordinates separate points even without separation
properties of the colour space. Complete regularity of the latter
then suffices to give a Tychonoff space. -/
theorem tychonoff [CompletelyRegularSpace Y] :
    CompletelyRegularSpace D.Space ∧ T2Space D.Space := ⟨inferInstance,inferInstance⟩

/-- The colour is an open continuous surjection. -/
theorem projection :
    Continuous D.colour ∧ IsOpenMap D.colour ∧ Surjective D.colour :=
  ⟨D.continuous_colour,D.presentation.open_colour,D.onto_colour⟩

end Data

variable (ht : ExistsBinarySouslinTree) (ch : 𝔠 = ℵ₁)

/-- The open map to the interval lifts countably many disjoint dense subsets. -/
theorem omega_resolvable : OmegaResolvableSpace (Space ht ch) := by
  refine OmegaResolvableSpace.of_isOpenMap (interval ht ch).projection.2.1
    (OmegaResolvableSpace.of_locallyCompact ?_)
  intro h
  obtain ⟨x,hx⟩ := h.exists_isOpen_singleton
  have he := (show IsClopen ({x} : Set unitInterval) from ⟨isClosed_singleton,hx⟩).eq_univ
    (singleton_nonempty x)
  obtain ⟨y,hy⟩ := exists_ne x
  exact hy (he.symm.subset (mem_univ y))

end TopologyByExample.ProjectiveTree
