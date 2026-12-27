/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DownGenerator
public import TopologyByExample.Theorems.CellLike.Values

/-!
# The original vector of a retained generator

View a retained generator in the original free system with
its degree written as the successor of its new degree. Its
projection is the looped generator, and its realization has
not changed.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {P : Generators} {X : SSet.{0}} {p q : ℕ}

/-- Reindex the homogeneous component by an equality of degrees. -/
def regrade (h : p = q) (x : P.V p) : P.V q := h ▸ x

theorem regrade_val (A : P.Values X) (h : p = q) (x : P.V p) :
    A.val q (regrade h x) = A.val p x := by subst p; rfl

theorem regrade_coord (h : p = q) (x : P.V p) (i : P.I) :
    HEq (regrade h x i) (x i) := by subst p; rfl

theorem regrade_zero (h : p = q) (x : P.V p) (i : P.I) (e : x i = 0) :
    regrade h x i = 0 := by subst p; exact e

private theorem down_identity (hp : 0 < p) (e : p = q + 1) (a : SqOp p (q + 1))
    (h : HEq a (SqOp.id p)) : HEq (SqOp.down hp a) (SqOp.id (p - 1)) := by
  subst p
  have ha := eq_of_heq h
  subst a
  exact heq_of_eq (SqOp.loop_id q)

/-- The original generator in degree one higher. -/
def old (i : P.loop.I) : P.V (P.loop.deg i + 1) := regrade (loop_deg i).symm (P.gen i.val)

theorem old_val (A : P.Values X) (i : P.loop.I) : A.val _ (old i) = A.gen.val i.val :=
  regrade_val _ _ _

theorem down_old (i : P.loop.I) : P.down _ (old i) = P.loop.gen i := by
  funext j
  by_cases he : j = i
  · subst j
    rw [down_at, gen_self]
    have h := regrade_coord (loop_deg i).symm (P.gen i.val) i.val
    rw [gen_self] at h
    exact eq_of_heq (down_identity i.property (loop_deg i).symm _ h)
  · have hv : j.val ≠ i.val := fun e ↦ he (Subtype.ext e)
    rw [down_at, old, regrade_zero _ _ _ (gen_other hv), map_zero, gen_other he]

end Generators

end TopologyByExample.CellLike
