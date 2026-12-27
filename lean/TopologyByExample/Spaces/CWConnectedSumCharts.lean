/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumCover
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle024

/-!
# Euclidean charts for a connected sum

If each summand is homogeneous, its open cell supplies a chart which
can be carried to any point. The two punctured summands then give
charts of the same dimension covering the sum. This proves homogeneity
whenever the sum is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.CWConnectedSum

open CWComplexes LocalModels

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {A : Set X} {B : Set Y} {n : ℕ}

/-- A single open cell in a homogeneous space supplies charts everywhere. -/
theorem charts_of_open_cell [h : HomogeneousSpace X] (a : CellAttach X A n) :
    Charts X (Fin n → ℝ) := by
  let z : ball (0 : Fin n → ℝ) 1 := ⟨0, mem_ball_self zero_lt_one⟩
  have hz : At z (Fin n → ℝ) :=
    At.pull isOpen_ball.isOpenEmbedding_subtypeVal (self z.val)
  have ha := (hz.map a.eBall).push a.isClosed_A.isOpen_compl.isOpenEmbedding_subtypeVal
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨f, hf⟩ := h.out (a.eBall z).val x
  exact hf ▸ ha.map f

variable [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y]
  [HomogeneousSpace X] [HomogeneousSpace Y] (a : CellAttach X A n) (b : CellAttach Y B n)

/-- With homogeneous summands every point lies in a Euclidean chart
of the dimension of the top cells. -/
theorem charts : Charts (Space a b) (Fin n → ℝ) := by
  refine ⟨fun x ↦ ?_⟩
  have hx : x ∈ left a b ∪ right a b := by rw [cover]; trivial
  rcases hx with hx | hx
  · let f := (isClosed_singleton (x := a.center)).isOpen_compl.isOpenEmbedding_subtypeVal.comp
      (leftHomeomorph a b).isOpenEmbedding
    have hp : At (⟨x, hx⟩ : left a b) (Fin n → ℝ) :=
      At.pull f ((charts_of_open_cell a).out _)
    exact hp.push (open_left a b).isOpenEmbedding_subtypeVal
  · let f := (isClosed_singleton (x := b.center)).isOpen_compl.isOpenEmbedding_subtypeVal.comp
      (rightHomeomorph a b).isOpenEmbedding
    have hp : At (⟨x, hx⟩ : right a b) (Fin n → ℝ) :=
      At.pull f ((charts_of_open_cell b).out _)
    exact hp.push (open_right a b).isOpenEmbedding_subtypeVal

/-- A connected sum of compact homogeneous Hausdorff spaces with specified
open cells of the same dimension is homogeneous if connected. -/
theorem homogeneous [PreconnectedSpace (Space a b)] : HomogeneousSpace (Space a b) :=
  LocalModels.homogeneous ⟨n, (charts a b).out⟩

end TopologyByExample.CWConnectedSum
