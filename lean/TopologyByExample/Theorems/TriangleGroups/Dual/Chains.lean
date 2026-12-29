/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.LinearAlgebra.Quotient.Basic

/-!
# Free chains on a set

Linear maps out of the integral chains are determined by their
values on unit chains. We use this for the face maps and homotopies
of a product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

/-- Integral chains on a set. -/
abbrev Ch (S : Type*) := S →₀ ℤ

variable {S T : Type*} {M : Type*} [AddCommGroup M]

/-- A unit chain. -/
def atom (s : S) : Ch S := Finsupp.single s 1

theorem atom_apply [DecidableEq S] (s t : S) : atom s t = if s = t then 1 else 0 :=
  Finsupp.single_apply

/-- The linear extension of a function on the basis. -/
def lin (f : S → M) : Ch S →ₗ[ℤ] M := Finsupp.linearCombination ℤ f

@[simp] theorem lin_atom (f : S → M) (s : S) : lin f (atom s) = f s := by
  rw [lin, atom, Finsupp.linearCombination_single, one_smul]

@[elab_as_elim] theorem chain_induction {P : Ch S → Prop} (z : Ch S) (zero : P 0)
    (add : ∀ x y, P x → P y → P (x + y)) (term : ∀ (s : S) (k : ℤ), P (k • atom s)) :
    P z := by
  induction z using Finsupp.induction_linear with
  | zero => exact zero
  | add x y hx hy => exact add x y hx hy
  | single s k => simpa [atom, ← Finsupp.single_smul] using term s k

theorem on_atoms (f g : Ch S →ₗ[ℤ] M) (h : ∀ s, f (atom s) = g (atom s)) : f = g := by
  apply LinearMap.ext
  intro z
  induction z using chain_induction with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy]
  | term s k => rw [map_smul, map_smul, h]

/-- Functoriality of free chains. -/
def push (f : S → T) : Ch S →ₗ[ℤ] Ch T := lin fun s ↦ atom (f s)

@[simp] theorem push_atom (f : S → T) (s : S) : push f (atom s) = atom (f s) :=
  lin_atom _ _

/-- Sum of coefficients. -/
def aug (S : Type*) : Ch S →ₗ[ℤ] ℤ := lin fun _ ↦ 1

@[simp] theorem aug_atom (s : S) : aug S (atom s) = 1 := lin_atom _ _

/-- Bilinear extension of a function on pairs. -/
def bil (f : S → T → M) : Ch S →ₗ[ℤ] Ch T →ₗ[ℤ] M := lin fun s ↦ lin (f s)

@[simp] theorem bil_atom (f : S → T → M) (s : S) (t : T) :
    bil f (atom s) (atom t) = f s t := by simp [bil]

/-- Extend an equality on pairs of basis elements. -/
theorem on_pairs (f g : Ch S →ₗ[ℤ] Ch T →ₗ[ℤ] M)
    (h : ∀ s t, f (atom s) (atom t) = g (atom s) (atom t)) : f = g :=
  on_atoms f g fun s ↦ on_atoms _ _ (h s)

end TopologyByExample.TriangleGroups.Dual
