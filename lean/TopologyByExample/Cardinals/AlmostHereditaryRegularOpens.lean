/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.AlmostHereditaryDegree
public import TopologyByExample.Cardinals.OpenAlgebras
import Mathlib.Tactic.TypeStar

/-!
# Regular open sets and the almost hereditary Lindelöf degree

For an arbitrary open family, selecting just one representative of each
regularization suffices to cover its union by closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

/-- The regular open algebra bounds selection by closures for arbitrary open families. -/
theorem almostHereditaryLindelof_le_regularOpenCount (X : Type u) [TopologicalSpace X] :
    almostHereditaryLindelof X ≤ regularOpenCount X := by
  refine (almostHereditaryLindelof_le_iff (aleph0_le_regularOpenCount X)).mpr fun U ho ↦ ?_
  let r (s : Set X) := interior (closure s)
  obtain ⟨V, hV, hinj, he⟩ := (surjOn_image r U).exists_subset_injOn_image_eq
  refine ⟨V, hV, ?_, fun x hx ↦ ?_⟩
  · rw [← mk_image_eq_of_injOn _ _ hinj]
    refine le_trans (mk_le_mk_of_subset ?_) (le_max_right _ _)
    rintro _ ⟨s, _, rfl⟩
    exact isRegularOpen_interior_closure s
  obtain ⟨s, hs, hm⟩ := mem_sUnion.mp hx
  have h : r s ∈ r '' V := he ▸ mem_image_of_mem r hs
  obtain ⟨t, ht, heq⟩ := h
  refine mem_iUnion₂.mpr ⟨_, ht, interior_subset ?_⟩
  change x ∈ r t
  rw [heq]
  exact interior_maximal subset_closure (ho s hs) hm

/-- Countably many regular open sets suffice for almost hereditary Lindelöfness. -/
theorem almostHereditarilyLindelof_of_countablyManyRegularOpenSets {X : Type u}
    [TopologicalSpace X] [h : CountablyManyRegularOpenSets X] :
    AlmostHereditarilyLindelof X :=
  almostHereditaryLindelof_eq_aleph0_iff.mp (le_antisymm
    ((almostHereditaryLindelof_le_regularOpenCount X).trans
      (regularOpenCount_eq_aleph0_iff.mpr h).le) (aleph0_le_almostHereditaryLindelof X))

end TopologyByExample.Cardinals
