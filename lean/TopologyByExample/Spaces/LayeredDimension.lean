/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedBalogh
public import TopologyByExample.Theorems.WeakDimensionUnion

/-!
# Weak infinite dimension of Balogh's layered spaces

Each horizontal layer is discrete. Complete normality allows us to apply
the countable cover theorem without assuming the layers are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- The horizontal layers form a countable cover by weakly infinite-dimensional
subspaces, for every choice of the transformation. -/
theorem Balogh.weaklyInfiniteDimensional {ι : Type*} (d : Set ι → Set ι) :
    WeaklyInfiniteDimensionalSpace (Layers d) := by
  let F (n : ℕ) := {x : Layers d | x.height = n}
  apply PolishSpaces.weaklyInfiniteDimensional_of_countable_union (F := F)
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.height, rfl⟩
  intro n
  have op (U : Set (F n)) : IsOpen U := by
    let s : Set ι := {a | (⟨⟨a, n⟩, rfl⟩ : F n) ∈ U}
    refine isOpen_induced_iff.mpr ⟨cell d n s, isOpen_cell d n s, ?_⟩
    ext x
    obtain ⟨⟨a, k⟩, hx⟩ := x
    change k = n at hx
    subst k
    simp [cell, s]
  refine ⟨fun A B h ↦ ⟨fun _ ↦ ∅, fun n ↦ ?_, iInter_const _⟩⟩
  exact ⟨isClosed_empty, A n, (A n)ᶜ, op _, op _, disjoint_compl_right, Subset.rfl,
    disjoint_left.mp (h n).2.2.symm, by simp⟩

/-- The marked instance is weakly infinite-dimensional. -/
theorem MarkedBalogh.weaklyInfiniteDimensional :
    WeaklyInfiniteDimensionalSpace MarkedBalogh.Space :=
  Balogh.weaklyInfiniteDimensional MarkedBalogh.system.d

end TopologyByExample
