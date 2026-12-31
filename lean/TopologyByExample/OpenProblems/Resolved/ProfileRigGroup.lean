/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigRestricted
import Mathlib.Tactic

/-!
# An affine group with a central term

The sum of the local forms defines the cocycle on the translation
subgroup. The resulting group acts affinely on each row.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


namespace Family

variable (F : Family)

/-- Central extension of the vector group, with the restricted product acting. -/
@[ext] structure J where
  /-- The central coordinate. -/
  c : ZMod 2
  /-- The vector coordinate. -/
  v : F.L
  /-- The acting coordinate. -/
  d : F.D

variable {F}

namespace J

instance : One F.J := ⟨⟨0, 0, 1⟩⟩

instance : Mul F.J := ⟨fun g h ↦
  ⟨g.c + h.c + pair g.v (actRow g.d h.v), g.v + actRow g.d h.v, g.d * h.d⟩⟩

instance : Inv F.J := ⟨fun g ↦
  ⟨-g.c + pair g.v g.v, -actRow g.d⁻¹ g.v, g.d⁻¹⟩⟩

@[simp] theorem one_c : (1 : F.J).c = 0 := rfl
@[simp] theorem one_v : (1 : F.J).v = 0 := rfl
@[simp] theorem one_d : (1 : F.J).d = 1 := rfl

theorem mul_c (g h : F.J) :
    (g * h).c = g.c + h.c + pair g.v (actRow g.d h.v) := rfl

theorem mul_v (g h : F.J) : (g * h).v = g.v + actRow g.d h.v := rfl

theorem mul_d (g h : F.J) : (g * h).d = g.d * h.d := rfl

theorem inv_c (g : F.J) : (g⁻¹).c = -g.c + pair g.v g.v := rfl

theorem inv_v (g : F.J) : (g⁻¹).v = -actRow g.d⁻¹ g.v := rfl

theorem inv_d (g : F.J) : (g⁻¹).d = g.d⁻¹ := rfl

instance : Group F.J := Group.ofLeftAxioms
  (fun g h k ↦ by
    apply J.ext
    · simp only [mul_c, mul_v, mul_d, actRow_mul, actRow_add, add_pair, pair_add, pair_actRow]
      abel
    · simp only [mul_v, mul_d, actRow_mul, actRow_add, add_assoc]
    · simp only [mul_d, mul_assoc])
  (fun g ↦ by simp [J.ext_iff, mul_c, mul_v, mul_d])
  (fun g ↦ by
    apply J.ext
    · simp only [mul_c, inv_c, inv_v, inv_d, neg_pair, pair_actRow, one_c]
      abel
    · simp [mul_v, inv_v, inv_d]
    · simp [mul_d, inv_d])

/-- Translation at central height zero. -/
def tr (u : F.L) : F.J := ⟨0, u, 1⟩

/-- Acting group as a subgroup of the affine group. -/
def lift : F.D →* F.J where
  toFun d := ⟨0, 0, d⟩
  map_one' := rfl
  map_mul' := by intros; simp [J.ext_iff, mul_c, mul_v, mul_d]

/-- Restrict an affine transformation to a row. -/
def applyRow (g : F.J) (i : ℕ) (v : Row (F.X i)) := g.v.val i + move (g.d.val i) v

@[simp] theorem applyRow_one (i : ℕ) (v : Row (F.X i)) :
    applyRow (1 : F.J) i v = v := by simp [applyRow]

@[simp] theorem applyRow_mul (g h : F.J) (i : ℕ) (v : Row (F.X i)) :
    applyRow (g * h) i v = applyRow g i (applyRow h i v) := by
  simp [applyRow, mul_v, mul_d, move_mul, move_add, add_assoc]

/-- The disjoint union of the rows. -/
def Places (F : Family) := Σ i, Row (F.X i)

instance : MulAction F.J (Places F) where
  smul g x := ⟨x.1, applyRow g x.1 x.2⟩
  one_smul x := congrArg (Sigma.mk x.1) (applyRow_one x.1 x.2)
  mul_smul g h x := congrArg (Sigma.mk x.1) (applyRow_mul g h x.1 x.2)

/-- Place an element of one acting group in its own column. -/
def place (F : Family) (i : ℕ) : F.H i →* F.J where
  toFun a := lift (axis (F := F) i a)
  map_one' := by
    rw [show axis (F := F) i 1 = 1 from Subtype.ext (Pi.mulSingle_one _), map_one]
  map_mul' a b := by
    rw [← map_mul]
    exact congrArg lift (Subtype.ext (Pi.mulSingle_mul _ _ _))

@[simp] theorem place_c (i : ℕ) (a : F.H i) : (place F i a).c = 0 := rfl

@[simp] theorem place_v (i : ℕ) (a : F.H i) : (place F i a).v = 0 := rfl

@[simp] theorem place_d (i : ℕ) (a : F.H i) : (place F i a).d = axis (F := F) i a := rfl

/-- Recover one coordinate of the acting group. -/
def read (F : Family) (i : ℕ) : F.J →* F.H i where
  toFun g := g.d.val i
  map_one' := rfl
  map_mul' _ _ := rfl

@[simp] theorem read_place (i : ℕ) (a : F.H i) : read F i (place F i a) = a := axis_eq _ _

/-- On a tail every vector lies in the diagonal and every action is trivial. -/
theorem tail (g : F.J) : ∃ n, ∀ i ≥ n, (g.v.val i).1 = (g.v.val i).2 ∧ g.d.val i ∈ F.K i :=
  eventually_atTop.mp (Eventually.and g.v.property g.d.property)

end J

end Family

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
