/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Rotation
public import TopologyByExample.Spaces.SeifertOrder.StarZero
public import TopologyByExample.Spaces.SeifertOrder.StarFive
public import TopologyByExample.Spaces.SeifertOrder.StarEdges
public import TopologyByExample.Spaces.SeifertOrder.StarFaces
public import TopologyByExample.Spaces.SeifertOrder.StarSeventy
public import TopologyByExample.Spaces.SeifertOrder.StarLast
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Three-dimensional charts on the eighty-vertex order complex

The order automorphism has sixteen orbits. Transport a point until
its greatest supported vertex has a checked reduction to the octahedron,
then pull the open star chart back by the inverse homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologyByExample.McCord TopologyByExample.FlagCone

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open LocalModels

/-- The geometric realization of the nonempty chains in the eighty-point order. -/
abbrev Space := Realization sphere.Space

private def atlas : List Description :=
  [starZero, starFive] ++ starEdges ++ starFaces ++ [starSeventy, starLast]

private theorem valid : atlas.all (Description.valid sphere) = true := by
  simp only [atlas, List.all_append, List.all_cons, List.all_nil, starZero_valid,
    starFive_valid, starEdges_valid, starFaces_valid, starSeventy_valid, starLast_valid,
    Bool.and_true]

private def covered (a : sphere.Space) := atlas.any (fun d ↦ a.val == d.center)

private def reaches (a : sphere.Space) : ℕ → Bool
  | 0 => covered a
  | n + 1 => covered a || reaches (advance a) n

set_option maxRecDepth 10000 in
private theorem covers : (vertices sphere).all (fun a ↦ reaches a 4) = true := by decide +kernel

private theorem chart (w : Space) (h : covered w.greatestVertex = true) :
    At w (Fin 3 → ℝ) := by
  obtain ⟨d, hd, he⟩ := List.any_eq_true.mp h
  obtain ⟨e⟩ := Description.chart (List.all_eq_true.mp valid d hd) (beq_iff_eq.mp he)
  let a := w.greatestVertex
  let z : star a := ⟨w, w.weight_greatestVertex_pos⟩
  have ho : IsOpen {v : Space | 0 < v.weight a} :=
    isOpen_lt continuous_const (Realization.continuous_weight a)
  exact ((LocalModels.self z).change e).push ho.isOpenEmbedding_subtypeVal

private theorem pulled (n : ℕ) (w : Space) (h : reaches w.greatestVertex n = true) :
    At w (Fin 3 → ℝ) := by
  induction n generalizing w with
  | zero => exact chart w h
  | succ n ih =>
    rw [reaches, Bool.or_eq_true] at h
    rcases h with h | h
    · exact chart w h
    have hc := ih (rotation w) (by rw [rotation_greatestVertex]; exact h)
    simpa using hc.map rotation.symm

/-- The realization has Euclidean charts of dimension three. -/
theorem euclidean (w : Space) : At w (Fin 3 → ℝ) :=
  pulled 4 w (List.all_eq_true.mp covers _ (mem_vertices w.greatestVertex))

/-- The dimension of the local Euclidean model is constant. -/
theorem fixed : Fixed false Space :=
  ⟨3, euclidean⟩

end TopologyByExample.FinitePoset.SmallOrders.Seifert
