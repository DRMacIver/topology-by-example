/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerBase

/-!
# Simplices with a common basepoint

A based simplex has all its vertices at the prescribed point. Its faces
are again based there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Convexity

namespace TopologyByExample.CWPower

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- Every vertex of the simplex maps to the basepoint. -/
def Based (o : X) (s : Simplex X n) : Prop :=
  ∀ i : Fin (n + 1), s (StdSimplex.single i) = o

/-- All faces of a based simplex are based. -/
theorem Based.face {o : X} {s : Simplex X (n + 1)} (h : Based o s) (i : Fin (n + 2)) :
    Based o (s.comp (stdFaceMap i)) := by
  intro j
  simp only [stdFaceMap, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
    StdSimplex.map_single, h _]

end TopologyByExample.CWPower
