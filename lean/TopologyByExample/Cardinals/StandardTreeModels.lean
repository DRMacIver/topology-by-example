/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Spaces.RigidTreeLayer

/-!
# Varying the ultrafilters in a countable tree layer

Quantify over witnesses to the same existence theorem used to build the
space. The induced topology of the original layer satisfies this description.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Filter

namespace TopologyByExample.Cardinals.Standard

open Kannan

/-- The π-weight of layer zero can be κ for some choice of incomparable
ultrafilters refining the specified row filter. -/
def AdmitsTreePiWeight (κ : Cardinal.{0}) : Prop :=
  ∃ v : ℕ → Ultrafilter D, (∀ n, (v n : Filter D) ≤ rows) ∧
    (∀ i j, i ≠ j → ∀ g : D → D, (v i).map g ≠ v j) ∧
    ∃ t : TopologicalSpace Node, (∀ A, @IsOpen Node t A ↔
      ∀ x ∈ A, ∀ᶠ d in (v (label (0, x)) : Filter D), d :: x ∈ A) ∧
      @piWeight Node t = κ

/-- The original layer supplies an instance of the parameterised problem. -/
theorem admits_treePiWeight : AdmitsTreePiWeight (piWeight RigidTreeLayer.X) := by
  refine ⟨exists_incomparable.choose, exists_incomparable.choose_spec.1,
    exists_incomparable.choose_spec.2, inferInstanceAs (TopologicalSpace RigidTreeLayer.X),
    fun _ ↦ RigidTreeLayer.isOpen_iff_treeOpen, rfl⟩

end TopologyByExample.Cardinals.Standard
