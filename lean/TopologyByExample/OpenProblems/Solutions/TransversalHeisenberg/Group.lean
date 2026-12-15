/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import Mathlib.Topology.Instances.ZMod
public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# A Boolean Heisenberg group

We pair a countable product of two-element groups with its continuous characters. The center
coordinate records the value of a character on the other element's product coordinate.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Filter TopologicalSpace Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg

/-- The two-element discrete field. -/
abbrev B := ZMod 2
/-- The compact Boolean product. -/
abbrev E := ℕ → B
/-- Continuous characters with values in the two-element field. -/
abbrev D := E →ₜ+ B

/-- The Heisenberg group of the evaluation pairing. -/
structure H where
  /-- Character coordinate. -/
  d : D
  /-- Compact product coordinate. -/
  e : E
  /-- Central coordinate. -/
  z : B

/-- Coordinates of the underlying set. -/
def coord : H ≃ D × E × B where
  toFun p := (p.d, p.e, p.z)
  invFun p := ⟨p.1, p.2.1, p.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

instance : Mul H := ⟨fun p q => ⟨p.d + q.d, p.e + q.e, p.z + q.z + p.d q.e⟩⟩
instance : One H := ⟨⟨0, 0, 0⟩⟩
instance : Inv H := ⟨fun p => ⟨-p.d, -p.e, -p.z + p.d p.e⟩⟩
lemma mul_mk (p q : H) : p * q = ⟨p.d + q.d, p.e + q.e, p.z + q.z + p.d q.e⟩ := rfl

lemma inv_mk (p : H) : p⁻¹ = ⟨-p.d, -p.e, -p.z + p.d p.e⟩ := rfl
lemma d_neg (d : D) (e : E) : (-d) e = -d e := rfl
lemma d_zero (e : E) : (0 : D) e = 0 := rfl

instance : Group H where
  mul_assoc a b c := by
    simp only [mul_mk, H.mk.injEq, ContinuousAddMonoidHom.add_apply, map_add]
    exact ⟨add_assoc .., add_assoc .., by abel⟩
  one_mul p := by cases p; simp [mul_mk, show (1 : H) = ⟨0, 0, 0⟩ from rfl]
  mul_one p := by cases p; simp [mul_mk, show (1 : H) = ⟨0, 0, 0⟩ from rfl]
  inv_mul_cancel p := by
    rw [mul_mk, inv_mk, show (1 : H) = ⟨0, 0, 0⟩ from rfl]
    simp only [H.mk.injEq, d_neg, neg_add_cancel, true_and]
    abel

/-- The copy of the compact product. -/
def axis (e : E) : H := ⟨0, e, 0⟩
/-- The subgroup detected by vanishing character coordinate. -/
def K : Subgroup H where
  carrier := {g | g.d = 0}
  one_mem' := rfl
  mul_mem' := by intro p q hp hq; change p.d + q.d = 0; rw [hp, hq, zero_add]
  inv_mem' := by intro p hp; change -p.d = 0; rw [hp, neg_zero]

/-- Commutator with a product coordinate determines the evaluation of the character. -/
lemma comm_axis (p : H) (e : E) :
    p * axis e * p⁻¹ * (axis e)⁻¹ = ⟨0, 0, p.d e⟩ := by
  simp only [mul_mk, inv_mk, axis, H.mk.injEq,
    map_neg, add_zero, d_zero, neg_zero, add_neg_cancel, true_and]
  constructor <;> abel

/-- Different coordinate projections are distinct characters. -/
def χ (i : ℕ) : D := ⟨Pi.evalAddMonoidHom (fun _ : ℕ => B) i, continuous_apply i⟩

lemma chi_injective : Injective χ := by
  intro i j h
  by_contra hn
  have hh := DFunLike.congr_fun h (Pi.single i (1 : B))
  change (Pi.single i 1 : E) i = (Pi.single i 1 : E) j at hh
  simp [hn] at hh

end TopologyByExample.OpenProblems.Solutions.TransversalHeisenberg
