/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Frame
public import TopologyByExample.Theorems.CellLike.ProductCoordinates

/-!
# Polynomial and simple systems on simultaneous cocycle spaces

For positive degrees, with finitely many factors up to each degree, the
pullbacks of the polynomial generators on each coordinate freely
generate the cohomology in every degree. Their powers of two constitute the preferred
simple generating system.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

theorem act_pow {X Y : SSet.{0}} (f : X ⟶ Y) (x : H Y) (n : ℕ) :
    act f (x ^ n) = act f x ^ n := by
  induction n with
  | zero => rw [pow_zero, pow_zero, act_one]
  | succ n ih => rw [pow_succ, act_mul, ih, pow_succ]

namespace EM

open Space

variable {K : Type} {g : K → ℕ}

/-- A choice of polynomial word system on each coordinate. -/
abbrev Frames (g : K → ℕ) := ∀ k, Frame (g k)

/-- The canonical choice in positive degrees. -/
def frames (h : ∀ k, 0 < g k) : Frames g := fun k ↦ by
  have hk := h k
  exact (Nat.sub_add_cancel hk) ▸ frame (g k - 1)

namespace Frames

variable (A : Frames g)

/-- The indices of polynomial generators. -/
abbrev Index := Σ k, (A k).Index

/-- The polynomial generators in all coordinates. -/
abbrev poly : Family (EM g) A.Index := parts g (fun k ↦ (A k).poly)

/-- The simple system in all coordinates. -/
abbrev simple : Family (EM g) (Σ k, ℕ × (A k).Index) := parts g (fun k ↦ (A k).simple)

theorem poly_lower (z : A.Index) : g z.1 ≤ A.poly.deg z := ((A z.1).valid z.2).lower

theorem poly_pos (z : A.Index) : 0 < A.poly.deg z := (A z.1).degree_pos z.2

theorem poly_finite (hg : FiniteDegrees g) : A.poly.LocallyFinite :=
  parts_finite _ hg (fun k ↦ (A k).finite) (fun k i ↦ ((A k).valid i).lower)

theorem simple_finite (hg : FiniteDegrees g) : A.simple.LocallyFinite :=
  parts_finite _ hg (fun k ↦ (A k).simple_finite) (fun k i ↦ ((A k).simple_valid i).lower)

theorem simple_basis (hg : FiniteDegrees g) : A.simple.simple.Basis :=
  parts_basis _ hg (fun k ↦ (A k).simple_basis) (fun k ↦ (A k).simple_finite)
    (fun k i ↦ ((A k).simple_valid i).lower)

/-- Place the power of two inside the index for the chosen coordinate. -/
def indexEquiv : (Σ k, ℕ × (A k).Index) ≃ ℕ × A.Index where
  toFun z := (z.2.1, ⟨z.1, z.2.2⟩)
  invFun z := ⟨z.2.1, z.1, z.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem dyadic_degree (z : Σ k, ℕ × (A k).Index) :
    A.poly.dyadic.deg (A.indexEquiv z) = A.simple.deg z := by
  obtain ⟨k, r, i⟩ := z
  change (A k).poly.dyadic.deg (r, i) = (A k).simple.deg (r, i)
  rw [(A k).simple_eq]

theorem dyadic_value (z : Σ k, ℕ × (A k).Index) :
    A.poly.dyadic.val (A.indexEquiv z) = A.simple.val z := by
  obtain ⟨k, r, i⟩ := z
  rw [Family.dyadic_val, parts_val, parts_val]
  dsimp only [indexEquiv, Equiv.coe_fn_mk]
  rw [(A k).simple_eq, Family.dyadic_val]
  simp only [act_pow]
  rfl

theorem basis (hg : FiniteDegrees g) : A.poly.powers.Basis := by
  apply Family.powers_basis
  exact A.poly.dyadic.simple_basis_equiv A.simple A.indexEquiv
    A.dyadic_degree A.dyadic_value (A.simple_basis hg)

theorem simple_words : A.simple = (Classifier.fundamental g).words Sigma.fst
    (fun z : Σ k, ℕ × (A k).Index ↦ (A z.1).simpleWord z.2) := by
  refine Family.ext (fun _ ↦ rfl) fun z ↦ ?_
  rw [parts_val, evaluate_value, Family.words_val, ← proj_fundamental g, Iterated.eval_act]

end Frames

end EM

end TopologyByExample.CellLike
