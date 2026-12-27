/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Down

/-!
# Coordinates of the loop projection

On a single generator composed with an operation the projection
is given by the loop of that very operation. This formula uses
the original generator index even when the degree is a variable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {P : Generators} {n : ℕ}

/-- Retain a generator of positive degree. -/
abbrev retain (i : P.I) (hi : 0 < P.deg i) : P.loop.I := ⟨i, hi⟩

theorem retain_val (i : P.I) (hi : 0 < P.deg i) : (retain i hi).val = i := rfl

theorem retain_deg (i : P.I) (hi : 0 < P.deg i) :
    P.loop.deg (retain i hi) = P.deg i - 1 := rfl

theorem down_gen (i : P.I) (hi : 0 < P.deg i) (a : SqOp (P.deg i) (n + 1)) :
    P.down n (P.apply a (P.gen i)) =
      P.loop.apply (SqOp.down hi a) (P.loop.gen (retain i hi)) := by
  funext j
  by_cases he : j = retain i hi
  · subst j
    rw [down_at, apply_def, apply_def, gen_self, SqOp.comp_id]
    rw [gen_self, SqOp.comp_id]
  · have hv : j.val ≠ i := fun e ↦ he (Subtype.ext e)
    rw [down_at, apply_def, gen_other hv, SqOp.comp_zero, map_zero, apply_def,
      gen_other he, SqOp.comp_zero]

end Generators

end TopologyByExample.CellLike
