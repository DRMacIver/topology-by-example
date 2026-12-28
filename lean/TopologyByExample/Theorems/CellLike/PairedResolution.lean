/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CellLikeLimit
public import TopologyByExample.Theorems.CellLike.ThreadMap
public import TopologyByExample.Theorems.CellLike.EssentialStage

/-!
# Cell-like maps with an arbitrarily large dimension gap

The two inverse limits are compact metrizable spaces. The
source has covering dimension at most two. The lower bound
for the target can be prescribed in advance.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace Poly

namespace Paired

variable {m : ℕ} (D : Paired m)

theorem compactum_fibre (y : D.Y) : Compactum (D.resolve ⁻¹' {y} : Set D.X) := by
  rw [D.fibre]
  exact Inverse.compactum_threads D.b (D.closed_sections y) (fun _ ↦ nonempty_slice _)
    (D.map_sections y) (D.contracts_sections y)

theorem cellMap : CellMap D.resolve :=
  ⟨D.continuous_resolve, D.surjective_resolve, D.compactum_fibre⟩

end Paired

open Paired

theorem arbitrary_gap (n : ℕ) :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (f : X → Y),
      CompactSpace X ∧ MetrizableSpace X ∧ CompactSpace Y ∧ MetrizableSpace Y ∧
      CoveringDimLe X 2 ∧ ¬ CoveringDimLe Y n ∧ CellMap f := by
  obtain ⟨D⟩ := paired_nonempty (by omega : 2 ≤ n + 2)
  exact ⟨D.X, D.Y, inferInstance, inferInstance, D.resolve, inferInstance, inferInstance,
    inferInstance, inferInstance, D.upper, D.lower (by omega), D.cellMap⟩

end TopologyByExample.CellLike
