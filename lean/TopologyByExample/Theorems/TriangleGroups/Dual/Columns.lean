/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.OrbitSums
public import TopologyByExample.Theorems.TriangleGroups.Dual.Equivariant

/-!
# Columns of a chain on an orbit

For each cell the coefficients on its translates can instead be
read at that cell after translating the entire chain backwards.
In this form the differential can be applied before summing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

private theorem sample_push {G S : Type} [Group G] [MulAction G S] [IsCancelSMul G S]
    (z : Ch S) (x : S) (g : G) :
    sample G x z g = push (fun y ↦ g⁻¹ • y) z x := by
  classical
  induction z using chain_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | term a k =>
    simp only [map_smul, Finsupp.smul_apply, sample_apply, push_atom, atom_apply,
      inv_smul_eq_iff]

namespace Diagram

open Product

variable {t u : Signature} {G : Type} [Group G] (R : Diagram t u G)

/-- The coefficients along the orbit of a product cell. -/
def column (n) (z : Ch (Cells t u n)) (x : Cells t u n) : Ch G :=
  letI := R.act n
  letI := R.free_action n
  sample G x z

/-- A coefficient after passing to orbits, read on the original basis. -/
def read (n) (z : Ch (Cells t u n)) (x : Cells t u n) : ℤ :=
  letI := R.act n
  coeff G z x

theorem read_invariant (n) (z : Ch (Cells t u n)) (g : G) (x) :
    R.read n z (move (R.a g) (R.b g) n x) = R.read n z x := by
  let _ := R.act n
  exact coeff_smul G z x g

theorem read_column (n) (z : Ch (Cells t u n)) (x) :
    R.read n z x = aug _ (R.column n z x) := by
  let _ := R.act n
  have := R.free_action n
  exact coeff_sample G z x

theorem column_push (n) (z : Ch (Cells t u n)) (x) (g : G) :
    R.column n z x g = push (move (R.a g)⁻¹ (R.b g)⁻¹ n) z x := by
  let _ := R.act n
  have := R.free_action n
  rw [← map_inv, ← map_inv]
  exact sample_push z x g

theorem column₂ (z : Ch (C₂ t u)) (x) (g : G) :
    R.column 2 z x g = L₂ (R.a g)⁻¹ (R.b g)⁻¹ z x :=
  R.column_push _ _ _ _

theorem column₃ (z : Ch (C₃ t u)) (x) (g : G) :
    R.column 3 z x g = L₃ (R.a g)⁻¹ (R.b g)⁻¹ z x :=
  R.column_push _ _ _ _

theorem column₄ (z : Ch (C₄ t u)) (x) (g : G) :
    R.column 4 z x g = L₄ (R.a g)⁻¹ (R.b g)⁻¹ z x :=
  R.column_push _ _ _ _

theorem column_D₃ (z : Ch (C₃ t u)) (x) (g : G) :
    R.column 2 (D₃ t u z) x g = D₃ t u (L₃ (R.a g)⁻¹ (R.b g)⁻¹ z) x := by
  rw [column₂]
  exact congrArg (fun v : Ch (C₂ t u) ↦ v x)
    (DFunLike.congr_fun (D₃_L₃ (R.a g)⁻¹ (R.b g)⁻¹).symm z)

theorem column_D₄ (z : Ch (C₄ t u)) (x) (g : G) :
    R.column 3 (D₄ t u z) x g = D₄ t u (L₄ (R.a g)⁻¹ (R.b g)⁻¹ z) x := by
  rw [column₃]
  exact congrArg (fun v : Ch (C₃ t u) ↦ v x)
    (DFunLike.congr_fun (D₄_L₄ (R.a g)⁻¹ (R.b g)⁻¹).symm z)

end Diagram

end TopologyByExample.TriangleGroups.Dual
