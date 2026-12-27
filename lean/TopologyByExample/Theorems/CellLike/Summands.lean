/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PairedResolution
public import TopologyByExample.Theorems.CellLike.CellSum
public import TopologyByExample.Theorems.CellLike.SumDimension
import TopologyByExample.Theorems.MarkedSheetsSections

/-!
# Choosing the summands for the dimension-raising map

Use the dimension gaps in successive summands. Include an
identity map of a cube to prescribe the exact source dimension.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set Topology TopologicalSpace

/-- A cell-like map of compact metrizable spaces with a specified source bound. -/
structure Summand (d : ℕ) where
  /-- Domain. -/
  X : Type
  /-- Codomain. -/
  Y : Type
  [topX : TopologicalSpace X]
  [topY : TopologicalSpace Y]
  [compactX : CompactSpace X]
  [compactY : CompactSpace Y]
  [metricX : MetrizableSpace X]
  [metricY : MetrizableSpace Y]
  /-- The cell-like map. -/
  f : X → Y
  dim : CoveringDimLe X d
  cell : CellMap f

attribute [instance] Summand.topX Summand.topY Summand.compactX Summand.compactY
  Summand.metricX Summand.metricY

namespace Summand

theorem cube_upper (d : ℕ) : CoveringDimLe (Fin d → I) d := by
  let g : (Fin d → I) → (Fin d → I) × Unit := fun x ↦ (x, ())
  have hc : Continuous g := continuous_id.prodMk continuous_const
  have hi : Injective g := fun _ _ he ↦ congrArg Prod.fst he
  exact MarkedSheets.coveringDimLe_cube (hc.isClosedEmbedding hi).isInducing

theorem cell_id (X : Type*) [TopologicalSpace X] : CellMap (id : X → X) := by
  refine ⟨continuous_id, surjective_id, fun y ↦ ?_⟩
  change Compactum ({y} : Set X)
  exact Compactum.of_subsingleton

/-- The identity on the standard cube. -/
def cube (d : ℕ) : Summand d where
  X := Fin d → I
  Y := Fin d → I
  f := id
  dim := cube_upper d
  cell := cell_id _

theorem big (d n : ℕ) (hd : 2 ≤ d) : ∃ E : Summand d, ¬CoveringDimLe E.Y n := by
  obtain ⟨X, Y, _, _, f, _, _, _, _, hX, hY, hf⟩ := arbitrary_gap n
  exact ⟨{ X := X, Y := Y, f := f, dim := hX.mono hd, cell := hf }, hY⟩

theorem sequence (k : ℕ) : ∃ E : ℕ → Summand (k + 2),
    (¬CoveringDimLe (E 0).X (k + 1)) ∧ ∀ n, ¬CoveringDimLe (E (n + 1)).Y n := by
  choose F hF using fun n ↦ big (k + 2) n (by omega)
  exact ⟨fun i ↦ Nat.casesOn i (cube _) F,
    PolishSpaces.not_coveringDimLe_fin_unitInterval (k + 1), hF⟩

end Summand

end TopologyByExample.CellLike
