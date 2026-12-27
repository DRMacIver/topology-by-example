/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LinkedTriangles
public import TopologyByExample.Theorems.CellLike.Coefficients

/-!
# Removing a quotient-valued primitive

Lift the edge values using a pointed set section of the
quotient. Subtract their differential from the given
triangle cocycle. The remainder lifts uniquely to a
triangle cocycle over the kernel.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Coefficients

variable {G H' L V W : Type} [AddCommGroup G] [AddCommGroup H'] [AddCommGroup L]
variable {i : G →+ H'} {q : H' →+ L} (D : Coefficients i q)

/-- An arbitrary lift, made pointed at zero. -/
def pick (x : L) : H' := (D.onto x).choose - (D.onto 0).choose

theorem pick_zero : D.pick 0 = 0 := sub_self _

theorem project_pick (x : L) : q (D.pick x) = x := by
  rw [pick, map_sub, (D.onto x).choose_spec, (D.onto 0).choose_spec, sub_zero]

/-- Difference after subtracting a lifted coboundary. -/
def remainder (a : Linked q V) : TriangleCycle H' V :=
  a.x - TriangleCycle.diff (fun j k ↦ D.pick (a.z j k))
    (fun j ↦ by rw [a.diag, D.pick_zero])

theorem project_zero (a : Linked q V) (j k l : V) :
    q ((D.remainder a).val j k l) = 0 := by
  change q (a.x.val j k l - (D.pick (a.z k l) - D.pick (a.z j l) + D.pick (a.z j k))) = 0
  rw [map_sub, map_add, map_sub, D.project_pick, D.project_pick, D.project_pick, a.diff, sub_self]

include D in
theorem kernel_cycle (a : TriangleCycle H' V) (ha : ∀ j k l, q (a.val j k l) = 0) :
    ∃ b : TriangleCycle G V, ∀ j k l, i (b.val j k l) = a.val j k l := by
  choose w hw using fun j k l ↦ (D.kernel _).mp (ha j k l)
  refine ⟨⟨w, ?_, ?_, ?_⟩, hw⟩
  · intro j k
    exact D.inj (by rw [hw, a.left, map_zero])
  · intro j k
    exact D.inj (by rw [hw, a.right, map_zero])
  · intro j k l m
    apply D.inj
    rw [map_add, map_sub, hw, hw, hw, hw, a.boundary]

/-- Regard the remainder as a triangle cycle over the kernel. -/
def extract (a : Linked q V) : TriangleCycle G V :=
  (D.kernel_cycle (D.remainder a) (D.project_zero a)).choose

theorem extract_val (a : Linked q V) (j k l : V) :
    i ((D.extract a).val j k l) = (D.remainder a).val j k l :=
  (D.kernel_cycle (D.remainder a) (D.project_zero a)).choose_spec _ _ _

theorem read_extract (a : Linked q V) (u : W → V) :
    D.extract (a.read u) = (D.extract a).read u := by
  apply TriangleCycle.ext
  intro j k l
  apply D.inj
  change _ = i ((D.extract a).val (u j) (u k) (u l))
  rw [D.extract_val, D.extract_val]
  rfl

/-- Regard a kernel-valued cycle as a linked cycle with zero primitive. -/
def embed (a : TriangleCycle G V) : Linked q V where
  x := a.change i
  z _ _ := 0
  diag _ := rfl
  diff j k l := by
    change 0 - 0 + 0 = q (i (a.val j k l))
    rw [D.zero, sub_self, add_zero]

theorem extract_embed (a : TriangleCycle G V) : D.extract (D.embed a) = a := by
  apply TriangleCycle.ext
  intro j k l
  apply D.inj
  rw [D.extract_val]
  change i (a.val j k l) - (D.pick 0 - D.pick 0 + D.pick 0) = _
  rw [D.pick_zero, sub_self, add_zero, sub_zero]

end Coefficients

end TopologyByExample.CellLike
