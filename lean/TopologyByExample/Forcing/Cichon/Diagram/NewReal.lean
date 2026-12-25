/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Roots

/-!
# Retaining a new real through restriction

Any complete subalgebra containing the name of a Cohen coordinate
forces that this real differs from every old sequence. Only reflection
of the bottom element is needed in the downward direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Preparation

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- The constant name of a sequence of integers. -/
def checkReal (x : ℕ → ℕ) : RealName B := fun n => NatName.check (x n)

/-- This name is forced to differ from each ground real. -/
def NewReal (x : RealName B) : Prop := ∀ f, realEq x (checkReal f) = ⊥

variable {C : Type u} [CompleteBooleanAlgebra C]

theorem map_checkReal (e : CompleteLatticeHom B C) (x : ℕ → ℕ) :
    mapReal e (checkReal x) = checkReal x := by
  funext n
  ext k
  rw [mapReal_val, checkReal, checkReal, NatName.check, NatName.check]
  simp only [apply_ite e, map_top, map_bot]

theorem NewReal.pull {e : CompleteLatticeHom B C} (he : Function.Injective e)
    {x : RealName B} (hx : NewReal (mapReal e x)) : NewReal x := by
  intro f
  apply he
  rw [map_realEq, map_checkReal, hx f, map_bot]

/-- The empty past makes every distinguished root a new real. -/
theorem new_of_root {I L ι : Type u} [Zero L] {d : Layout I} {E : Engine d L}
    (a : E.Roots ι) (i : ι) : NewReal (a.reals i) := by
  intro f
  have h := (a.cohen i).different (a.without_le i) (a.missing i) (a.mem i) (checkReal f)
  rw [map_checkReal] at h
  change realEq (a.names i) _ = ⊥ at h
  rw [← a.map_names, ← map_checkReal (E.emb (show a.window ≤ ⊤ from le_top)),
    ← map_realEq, h, map_bot]

end Cichon

end TopologyByExample.Forcing
