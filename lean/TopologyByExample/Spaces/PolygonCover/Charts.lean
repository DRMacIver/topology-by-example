/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Geometry
public import TopologyByExample.Spaces.PolygonCover.Fan
import TopologyByExample.Spaces.SmallCover.CubeGraph

/-!
# The fan of the pentagon and heptagon

Start from the fan of the join of two pentagons and subdivide two
edges of the second polygon in succession.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

open CubeManifold (Fan Subdivides subdivide)

private def stage (n : V) (i j : V) : Prop :=
  i ≠ j ∧ (n < i ∨ n < j ∨ graph i j ∨ (i = 5 ∧ j = n) ∨ (i = n ∧ j = 5))

private instance (n : V) : DecidableRel (stage n) := fun i j ↦ by unfold stage; infer_instance

private abbrev old : Set V := {i | i ≤ 9}

private theorem hexagon : Subdivides (stage 9) (stage 10) old 9 5 10 := by
  constructor <;> decide +kernel

private theorem heptagon : Subdivides (stage 10) graph (insert 10 old) 10 5 11 := by
  constructor <;> decide +kernel

private def pentagons : Fan (stage 9) old ≃ₜ (Fin 4 → ℝ) :=
  let e := (subdivide CubeManifold.step₂).trans
    ((subdivide CubeManifold.step₁).trans CubeManifold.crossHomeo)
  (restrictFan (T := old) (next := stage 9) (S := insert 9 (insert 4 (↑CubeManifold.base)))
    (old := CubeManifold.rel CubeManifold.list₂) (by decide) (by decide +kernel)
    (by decide +kernel)).trans e

/-- A Euclidean model for the fan of the join. -/
theorem fan_euclidean : Nonempty (Fan graph Set.univ ≃ₜ (Fin 4 → ℝ)) :=
  let e := (subdivide heptagon).trans ((subdivide hexagon).trans pentagons)
  ⟨(Homeomorph.setCongr (congrArg (Fan graph) (Set.ext (by decide +kernel)))).trans e⟩

end TopologyByExample.PolygonCover
