/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Summands

/-!
# A cell-like map onto an infinite-dimensional compactum

For every finite source dimension at least two, take the
compactified sum of a sequence of maps with increasingly
large gaps, together with a cube of the required dimension.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set Topology TopologicalSpace CompactSum

/-- Cell-like dimension raising from any prescribed finite dimension at least two. -/
theorem dimension_raising (k : ℕ) :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (f : X → Y),
      CompactSpace X ∧ MetrizableSpace X ∧ CompactSpace Y ∧ MetrizableSpace Y ∧
      CoveringDimLe X (k + 2) ∧ ¬ CoveringDimLe X (k + 1) ∧
      (∀ n, ¬ CoveringDimLe Y n) ∧ CellMap f := by
  obtain ⟨E, hX, hY⟩ := Summand.sequence k
  let A := fun i ↦ (E i).X
  let B := fun i ↦ (E i).Y
  let f : ∀ i, A i → B i := fun i ↦ (E i).f
  exact ⟨CompactSum.Space A, CompactSum.Space B, inferInstance, inferInstance, CompactSum.join f,
    inferInstance, CompactSum.metrizable, inferInstance, CompactSum.metrizable,
    dimension_iff.mpr (fun i ↦ (E i).dim),
    fun h ↦ hX (dimension_iff.mp h 0),
    fun n h ↦ hY n (dimension_iff.mp h (n + 1)),
    cellMap_join f (fun i ↦ (E i).cell)⟩

end TopologyByExample.CellLike
