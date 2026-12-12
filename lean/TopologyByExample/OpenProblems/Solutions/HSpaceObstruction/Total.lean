/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Total singular chains over a field

We collect the singular chains of all degrees in one free module. The boundary and
the parity operator anticommute. This lets us write the cross product differential
without transporting along equalities of sums of degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

/-- The domain of a singular simplex. -/
abbrev Delta (n : ℕ) := StdSimplex ℝ (Fin (n + 1))

/-- Singular simplices of all dimensions. -/
abbrev Simplex (X : Type) [TopologicalSpace X] := Σ n : ℕ, C(Delta n, X)

/-- The direct sum of the singular chain groups. -/
abbrev Total (K X : Type) [Field K] [TopologicalSpace X] := Simplex X →₀ K

/-- A generator of the total chains. -/
def gen {n : ℕ} (f : C(Delta n, X)) : Total K X := Finsupp.single ⟨n, f⟩ 1

/-- The inclusion of the chains in degree `n`. -/
def inc (n : ℕ) : ConcreteChain K X n →ₗ[K] Total K X :=
  Finsupp.lmapDomain K K (fun f ↦ ⟨n, f⟩)

/-- Projection onto the chains of degree `n`. -/
def proj (n : ℕ) : Total K X →ₗ[K] ConcreteChain K X n :=
  Finsupp.lift _ K _ fun a : Simplex X ↦
    if h : a.1 = n then Finsupp.single (h ▸ a.2 : C(Delta n, X)) 1 else 0

/-- The total differential. -/
def bd : Total K X →ₗ[K] Total K X :=
  Finsupp.lift _ K _ fun a : Simplex X ↦ match a with
    | ⟨0, _⟩ => 0
    | ⟨n + 1, f⟩ => inc n (concreteBoundary K X n (Finsupp.single f 1))

/-- The parity involution. -/
def parity : Total K X →ₗ[K] Total K X :=
  Finsupp.lift _ K _ fun a : Simplex X ↦ (-1 : K) ^ a.1 • gen a.2

/-- Pushforward of total singular chains. -/
def push (f : C(X, Y)) : Total K X →ₗ[K] Total K Y :=
  Finsupp.lmapDomain K K fun a ↦ ⟨a.1, f.comp a.2⟩

/-- The usual augmentation, extended by zero on higher chains. -/
def aug : Total K X →ₗ[K] K :=
  Finsupp.lift _ K _ fun a : Simplex X ↦ if a.1 = 0 then 1 else 0

@[simp] theorem inc_single {n : ℕ} (f : C(Delta n, X)) (a : K) :
    inc n (Finsupp.single f a) = a • (gen f : Total K X) := by
  simp [inc, gen, Finsupp.smul_single]

@[simp] theorem proj_gen (m : ℕ) (f : C(Delta m, X)) :
    proj m (gen f : Total K X) = Finsupp.single f 1 := by
  simp [proj, gen]

theorem proj_gen_of_ne {m n : ℕ} (h : m ≠ n) (f : C(Delta m, X)) :
    proj n (gen f : Total K X) = 0 := by
  simp [proj, gen, h]

@[simp] theorem bd_gen_zero (f : C(Delta 0, X)) : bd (gen f : Total K X) = 0 := by
  simp [bd, gen]

@[simp] theorem bd_gen_succ {n : ℕ} (f : C(Delta (n + 1), X)) :
    bd (gen f : Total K X) = inc n (concreteBoundary K X n (Finsupp.single f 1)) := by
  simp [bd, gen]

@[simp] theorem parity_gen {n : ℕ} (f : C(Delta n, X)) :
    parity (gen f : Total K X) = (-1 : K) ^ n • gen f := by
  simp [parity, gen]

@[simp] theorem push_gen {n : ℕ} (f : C(Delta n, X)) (g : C(X, Y)) :
    push g (gen f : Total K X) = gen (g.comp f) := by
  simp [push, gen]

@[simp] theorem aug_gen {n : ℕ} (f : C(Delta n, X)) :
    aug (gen f : Total K X) = if n = 0 then 1 else 0 := by
  simp [aug, gen]

@[elab_as_elim]
theorem total_induction {P : Total K X → Prop} (x : Total K X)
    (zero : P 0) (add : ∀ a b, P a → P b → P (a + b))
    (smul : ∀ (r : K) a, P a → P (r • a))
    (single : ∀ n (f : C(Delta n, X)), P (gen f)) : P x := by
  induction x using Finsupp.induction_linear with
  | zero => exact zero
  | add a b ha hb => exact add a b ha hb
  | single a r =>
    simpa [gen, Finsupp.smul_single] using smul r _ (single a.1 a.2)

@[simp] theorem proj_inc (n : ℕ) (x : ConcreteChain K X n) : proj n (inc n x) = x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | single a r => simp [Finsupp.smul_single]

theorem proj_inc_of_ne {m n : ℕ} (h : m ≠ n) (x : ConcreteChain K X m) :
    proj n (inc m x) = 0 := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | single a r => simp [proj_gen_of_ne h]

@[simp] theorem bd_inc (n : ℕ) (x : ConcreteChain K X (n + 1)) :
    bd (inc (n + 1) x) = inc n (concreteBoundary K X n x) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | single a r =>
    rw [inc_single, map_smul, bd_gen_succ, ← map_smul, ← map_smul, Finsupp.smul_single,
      smul_eq_mul, mul_one]

@[simp] theorem bd_inc_zero (x : ConcreteChain K X 0) : bd (inc 0 x) = 0 := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | single a r => simp

@[simp] theorem proj_bd (n : ℕ) (x : Total K X) :
    proj n (bd x) = concreteBoundary K X n (proj (n + 1) x) := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single m f =>
    cases m with
    | zero => simp [proj_gen_of_ne (Nat.zero_ne_add_one n)]
    | succ m =>
      by_cases h : m = n
      · subst m; simp
      · rw [bd_gen_succ, proj_inc_of_ne h, proj_gen_of_ne (mt Nat.succ.inj h), map_zero]

@[simp] theorem proj_push (n : ℕ) (f : C(X, Y)) (x : Total K X) :
    proj n (push f x) = concreteMapChain K f n (proj n x) := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single m g =>
    by_cases h : m = n
    · subst m; simp
    · simp [proj_gen_of_ne h]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
