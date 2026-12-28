/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LabeledEdge
public import TopologyByExample.Theorems.CellLike.TetraCone
import Mathlib.Tactic.FinCases

/-!
# The filling of a triangle by a cone

Retracting a labeled tetrahedron to the three sides through
its first vertex gives a filling of the opposite boundary
in the two-dimensional skeleton.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace Weights

variable {P : Type*} {o a b c : P}

/-- The retract followed by the affine map of the tetrahedron. -/
def coneSpan (o a b c : P) (x : Geo 4) : Weights P :=
  affine ![o, a, b, c] (Geo.retract x)

/-- The disk consisting of three triangles through o. -/
def coneDisk (o a b c : P) (x : Geo 3) : Weights P :=
  coneSpan o a b c (Geo.face 0 x)

@[fun_prop]
theorem continuous_coneSpan (o a b c : P) : Continuous (coneSpan o a b c) :=
  (continuous_affine _).comp Geo.continuous_retract

@[fun_prop]
theorem continuous_coneDisk (o a b c : P) : Continuous (coneDisk o a b c) :=
  (continuous_coneSpan _ _ _ _).comp (Geo.face 0).continuous

theorem coneDisk_rim (o a b c : P) {x : Geo 3} (hx : Geo.Boundary x) :
    coneDisk o a b c x = affine ![a, b, c] x := by
  rw [coneDisk, coneSpan, Geo.retract_rim hx, affine_face]
  rfl

theorem coneSpan_first (o a b c : P) (x : Geo 3) :
    coneSpan o a b c (Geo.face 1 x) = affine ![o, b, c] x := by
  rw [coneSpan, Geo.retract_face (by decide), affine_face]
  congr 1
  funext i
  fin_cases i <;> rfl

theorem coneSpan_second (o a b c : P) (x : Geo 3) :
    coneSpan o a b c (Geo.face 2 x) = affine ![o, a, c] x := by
  rw [coneSpan, Geo.retract_face (by decide), affine_face]
  congr 1
  funext i
  fin_cases i <;> rfl

theorem coneSpan_third (o a b c : P) (x : Geo 3) :
    coneSpan o a b c (Geo.face 3 x) = affine ![o, a, b] x := by
  rw [coneSpan, Geo.retract_face (by decide), affine_face]
  congr 1
  funext i
  fin_cases i <;> rfl

variable [Fintype P] {s : Finset P}

theorem coneSpan_mem (ho : o ∈ s) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (x : Geo 4) :
    coneSpan o a b c x ∈ Skel 3 s := by
  apply affine_boundary _ (Geo.retract_boundary _)
  intro i
  fin_cases i
  · exact ho
  · exact ha
  · exact hb
  · exact hc

theorem coneDisk_mem (ho : o ∈ s) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (x : Geo 3) :
    coneDisk o a b c x ∈ Skel 3 s := coneSpan_mem ho ha hb hc _

end Weights

end TopologyByExample.CellLike
