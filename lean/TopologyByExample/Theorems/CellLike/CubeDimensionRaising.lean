/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.EnlargeQuotient
public import TopologyByExample.Theorems.CellLike.DimensionRaising
public import TopologyByExample.Theorems.EuclideanRecognition
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import Mathlib.Analysis.SpecialFunctions.Sigmoid

/-!
# Cell-like dimension raising on finite cubes

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CellLike

open Set Topology TopologicalSpace Function
open scoped unitInterval

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A cell-like map from a compactum onto an infinite-dimensional compactum
yields such a map on any compact metrizable space containing the domain. -/
theorem dimension_raising_of_embedding [CompactSpace X] [CompactSpace Y] [T2Space Y]
    [CompactSpace Z] [MetrizableSpace Z] {f : X → Y} (hf : CellMap f)
    (hy : ∀ n, ¬CoveringDimLe Y n) {e : X → Z} (he : IsEmbedding e) :
    ∃ (W : Type) (_ : TopologicalSpace W) (q : Z → W), CompactSpace W ∧ MetrizableSpace W ∧
      (∀ n, ¬CoveringDimLe W n) ∧ CellMap q :=
  ⟨_, _, Enlarge.collapse he.injective f, inferInstance, Enlarge.metrizable he hf.1,
    fun n h ↦ hy n (PolishSpaces.coveringDimLe_of_isClosedEmbedding
      (Enlarge.embedding he hf.1 hf.2.1) h), Enlarge.cellMap he hf⟩

/-- Embed a finite-dimensional compactum in a cube of dimension at least `2n+1`. -/
theorem cube_embedding [CompactSpace X] [MetrizableSpace X]
    {n d : ℕ} (hn : CoveringDimLe X n) (hd : 2 * n + 1 ≤ d) :
    ∃ g : X → (Fin d → I), IsEmbedding g := by
  obtain ⟨u, hu⟩ := (EuclideanRecognition.dense hn hd).nonempty
  have hc : Continuous (fun x i ↦ unitInterval.sigmoid (u x i)) :=
    continuous_pi fun i ↦ isEmbedding_sigmoid.continuous.comp
      ((continuous_apply i).comp hu.continuous)
  refine ⟨_, (hc.isClosedEmbedding ?_).isEmbedding⟩
  intro x y h
  exact hu.injective (funext fun i ↦ isEmbedding_sigmoid.injective (congrFun h i))

/-- Every cube of dimension at least five admits a cell-like map onto an
infinite-dimensional metrizable compactum. -/
theorem cube_dimension_raising (d : ℕ) (hd : 5 ≤ d) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (q : (Fin d → I) → Y),
      CompactSpace Y ∧ MetrizableSpace Y ∧ (∀ n, ¬CoveringDimLe Y n) ∧ CellMap q := by
  obtain ⟨X, Y, tX, tY, f, hX, mX, hY, mY, hx, -, hy, hf⟩ := dimension_raising 0
  obtain ⟨e, he⟩ := cube_embedding hx hd
  exact dimension_raising_of_embedding hf hy he

end TopologyByExample.CellLike
