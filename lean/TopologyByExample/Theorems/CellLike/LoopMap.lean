/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DownKernel
public import TopologyByExample.Theorems.CellLike.LinearExtension

/-!
# The induced map on looped systems

Every map preserves the kernel of the projection onto the looped
system. Its linear factorization commutes with all operations since
each operation lifts through the loop projection on operations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators.Map

variable {P Q R : Generators} {p q : ℕ}

theorem exists_loop (f : P.Map Q) (p : ℕ) :
    ∃ h : P.loop.V p →ₗ[F] Q.loop.V p, ∀ x,
      h (P.down p x) = Q.down p (f.atDegree _ x) :=
  linear_factor (P.down p) ((Q.down p).comp (f.atDegree _))
    (fun _ hx ↦ f.down_zero hx)

/-- Degreewise linear factorization. -/
def lower (f : P.Map Q) (p : ℕ) : P.loop.V p →ₗ[F] Q.loop.V p :=
  (f.exists_loop p).choose

theorem lower_down (f : P.Map Q) (x : P.V (p + 1)) :
    f.lower p (P.down p x) = Q.down p (f.atDegree _ x) :=
  (f.exists_loop p).choose_spec x

theorem lower_natural (f : P.Map Q) (a : SqOp p q) (x : P.loop.V p) :
    f.lower q (P.loop.apply a x) = Q.loop.apply a (f.lower p x) := by
  obtain ⟨b, rfl⟩ := SqOp.loop_surjective _ _ a
  obtain ⟨y, rfl⟩ := P.down_surjective _ x
  rw [← down_apply, f.lower_down, f.lower_down, f.natural, down_apply]

/-- Looping a map of free systems. -/
def loop (f : P.Map Q) : P.loop.Map Q.loop :=
  ⟨f.lower, f.lower_natural⟩

theorem loop_down (f : P.Map Q) (x : P.V (p + 1)) :
    f.loop.atDegree p (P.down p x) = Q.down p (f.atDegree _ x) :=
  f.lower_down x

theorem loop_comp (g : Q.Map R) (f : P.Map Q) :
    (g.comp f).loop = g.loop.comp f.loop := by
  apply ext
  intro p x
  obtain ⟨y, rfl⟩ := P.down_surjective _ x
  rw [comp_at, loop_down, loop_down, loop_down, comp_at]

theorem loop_zero (P Q : Generators) : (0 : P.Map Q).loop = 0 := by
  apply ext
  intro p x
  obtain ⟨y, rfl⟩ := P.down_surjective _ x
  rw [loop_down, zero_at, map_zero, zero_at]

end Generators.Map

end TopologyByExample.CellLike
