/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Normal
public import TopologyByExample.Spaces.RudinDiagonal.Diagonal

/-!
# A normal surface with a Gδ diagonal and no coarser metric

All assertions hold without an additional set-theoretic hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold

theorem injective_lower : Injective (point true) :=
  fun _ _ h ↦ congrArg Space.pos h

/-- The translated surface has countable extent. -/
theorem extent : ∀ A : Set Surface, ¬ A.Countable → ∃ x, AccPt x (𝓟 A) := by
  refine small.extent injective_lower (fun i ↦ range (param i)) lindelof_chart
    (fun d ↦ ⟨d, anchor d.1 d.2⟩) ?_
  rintro ⟨_ | _, d⟩
  · exact Or.inl ⟨d, rfl⟩
  exact Or.inr ⟨d, rfl⟩

/-- Even a single continuous map to a second-countable Urysohn
space is constant on all but countably many of the lower fibres. -/
theorem constant_fibres {Y : Type*} [TopologicalSpace Y] [T25Space Y]
    [SecondCountableTopology Y] {f : Surface → Y} (hf : Continuous f) :
    {x : I | ∃ y z : I, f (point true (x, y)) ≠ f (point true (x, z))}.Countable :=
  small.constant hf

/-- The surface admits no coarser metrizable topology. -/
theorem not_submetrizable : ¬ SubmetrizableSpace Surface :=
  small.no_metric injective_lower

/-- A ZFC example even with a fixed atlas in dimension two. -/
theorem example_surface :
    IsGδ (Set.diagonal Surface) ∧ LocalModels.Variable true Surface ∧
      NormalSpace Surface ∧ ¬ SubmetrizableSpace Surface :=
  ⟨gdelta, euclidean.withBoundary.variable, inferInstance, not_submetrizable⟩

end TopologyByExample.RudinDiagonal
