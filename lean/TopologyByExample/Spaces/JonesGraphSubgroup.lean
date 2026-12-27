/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphPieces
public import TopologyByExample.Spaces.BernsteinGroupCounterexample

/-!
# The subgroup and function of an additive Jones graph

The unique section of the first projection takes rational-affine
combinations to the corresponding combinations of graph points.
In particular its second coordinate is additive.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

namespace Example

variable (A : Example)

/-- The graph point with prescribed first coordinate. -/
def point (x : ℝ) : Plane := (A.axis.symm x).val

theorem point_mem (x) : A.point x ∈ A.graph := (A.axis.symm x).property

theorem point_fst (x) : (A.point x).1 = x := A.axis.apply_symm_apply _

theorem point_axis (p : A.graph) : A.point (A.axis p) = p.val :=
  congrArg Subtype.val (A.axis.symm_apply_apply _)

/-- The function whose graph is the given example. -/
def value (x : ℝ) : ℝ := (A.point x).2

theorem mem_iff_value {x y : ℝ} : (x, y) ∈ A.graph ↔ y = A.value x := by
  constructor
  · intro h
    exact congrArg Prod.snd (A.single h (A.point_mem x) (A.point_fst x).symm)
  rintro rfl
  have he : (x, A.value x) = A.point x := Prod.ext (A.point_fst x).symm rfl
  rw [he]
  exact A.point_mem _

variable {A}

theorem point_affine (h : Linear A.graph) (x y : ℝ) (r : ℚ) :
    A.point (x + r * y) = A.point x + r • A.point y := by
  apply A.single (A.point_mem _) (h _ (A.point_mem x) _ (A.point_mem y) r)
  rw [A.point_fst]
  change _ = (A.point x).1 + r • (A.point y).1
  rw [A.point_fst, A.point_fst, Rat.smul_def]

theorem additive (h : Linear A.graph) (x y) : A.value (x + y) = A.value x + A.value y := by
  have he : A.point (x + y) = A.point x + A.point y := by
    simpa using point_affine h x y 1
  exact congrArg Prod.snd he

theorem subgroup (h : Linear A.graph) : BernsteinGroup.Additive A.graph := by
  have hz : (0 : Plane) ∈ A.graph := by
    simpa using h _ (A.point_mem 0) _ (A.point_mem 0) (-1)
  refine ⟨⟨⟨⟨A.graph, ?_⟩, hz⟩, ?_⟩, rfl⟩
  · intro x y hx hy
    simpa using h _ hx _ hy 1
  · intro x hx
    simpa using h _ hz _ hx (-1)

theorem group (h : Linear A.graph) : AdmitsTopologicalGroupStructure A.graph :=
  (subgroup h).admits

end Example

end

end TopologyByExample.JonesGraph
