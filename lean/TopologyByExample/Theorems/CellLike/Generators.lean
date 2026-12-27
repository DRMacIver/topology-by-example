/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Generation

/-!
# Free unstable modules

A system of generators has a degree for each generator, with
finitely many generators below any bound. The free module has
one operation per generator in each degree. All but finitely
many of these operations automatically vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

/-- A system of generators of finite type. -/
structure Generators where
  /-- Names of the generators. -/
  I : Type
  /-- Degree of each generator. -/
  deg : I → ℕ
  finite : FiniteDegrees deg

namespace Generators

variable {P Q : Generators} {p q r : ℕ}

/-- The free module, by degree. -/
abbrev V (P : Generators) (p : ℕ) := ∀ i : P.I, SqOp (P.deg i) p

instance finiteV (P : Generators) (p : ℕ) : Finite (P.V p) := by
  let _ := P.finite p
  let f : P.V p → (∀ i : {i // P.deg i ≤ p}, SqOp (P.deg i.val) p) :=
    fun x i ↦ x i.val
  apply Finite.of_injective f
  intro x y h
  funext i
  by_cases hi : P.deg i ≤ p
  · exact congrFun h ⟨i, hi⟩
  · rw [(x i).zero_of_lt (not_le.mp hi), (y i).zero_of_lt (not_le.mp hi)]

/-- Action on a vector of operations. -/
def apply (P : Generators) (a : SqOp p q) : P.V p →ₗ[F] P.V q where
  toFun x i := a.comp (x i)
  map_add' x y := funext fun i ↦ a.comp_add (x i) (y i)
  map_smul' c x := funext fun i ↦ a.comp_smul c (x i)

theorem apply_def (a : SqOp p q) (x : P.V p) (i : P.I) :
    P.apply a x i = a.comp (x i) := rfl

theorem apply_zero (x : P.V p) : P.apply (0 : SqOp p q) x = 0 :=
  funext fun i ↦ SqOp.zero_comp (x i)

theorem apply_add (a b : SqOp p q) (x : P.V p) :
    P.apply (a + b) x = P.apply a x + P.apply b x :=
  funext fun i ↦ SqOp.add_comp a b (x i)

theorem apply_smul (c : F) (a : SqOp p q) (x : P.V p) :
    P.apply (c • a) x = c • P.apply a x :=
  funext fun i ↦ SqOp.smul_comp c a (x i)

theorem apply_nsmul (c : ℕ) (a : SqOp p q) (x : P.V p) :
    P.apply (c • a) x = c • P.apply a x := by
  induction c with
  | zero => rw [zero_smul, zero_smul, apply_zero]
  | succ c ih => rw [succ_nsmul, apply_add, ih, succ_nsmul]

theorem apply_comp (a : SqOp q r) (b : SqOp p q) (x : P.V p) :
    P.apply (a.comp b) x = P.apply a (P.apply b x) :=
  funext fun i ↦ SqOp.assoc a b (x i)

theorem apply_id (x : P.V p) : P.apply (SqOp.id p) x = x :=
  funext fun i ↦ SqOp.id_comp (x i)

theorem top_injective (P : Generators) (p : ℕ) :
    Injective (P.apply (SqOp.top p)) := by
  intro x y h
  exact funext fun i ↦ SqOp.top_injective _ _ (congrFun h i)

theorem vanish (h : ∀ i, p < P.deg i) (x : P.V p) : x = 0 :=
  funext fun i ↦ (x i).zero_of_lt (h i)

theorem active_finite (P : Generators) (n : ℕ) : Set.Finite {i | P.deg i ≤ n} :=
  Set.finite_coe_iff.mp (P.finite n)

/-- Generators up to a fixed degree. -/
def active (P : Generators) (n : ℕ) : Finset P.I := (P.active_finite n).toFinset

theorem mem_active {i : P.I} : i ∈ P.active p ↔ P.deg i ≤ p :=
  (P.active_finite p).mem_toFinset

theorem active_mono (P : Generators) (h : p ≤ q) : P.active p ⊆ P.active q :=
  fun _ hi ↦ mem_active.mpr ((mem_active.mp hi).trans h)

theorem inactive (x : P.V p) {i : P.I} (hi : i ∉ P.active p) : x i = 0 :=
  (x i).zero_of_lt (not_le.mp (fun h ↦ hi (mem_active.mpr h)))

end Generators

end TopologyByExample.CellLike
