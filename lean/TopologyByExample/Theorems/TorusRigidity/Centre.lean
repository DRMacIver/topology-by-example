/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Finiteness
public import Mathlib.GroupTheory.Transfer
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.Tactic.Group

/-!
# Finite conjugacy classes and the centre

In a finitely generated group with finite conjugacy classes, conjugation on the generators
detects the cosets of the centre and has finite image. The transfer to the centre is then
a positive power map. In a torsion-free group it is injective, forcing commutativity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function Subgroup
open Set (range)
open scoped IsMulCommutative

namespace TopologyByExample.TorusRigidity

variable {Γ : Type*} [Group Γ]

/-- A finitely generated group with finite conjugacy classes has centre of finite index. -/
theorem centre_finite_index [Group.FG Γ]
    (hf : ∀ s : Γ, (range fun k : Γ ↦ k * s * k⁻¹).Finite) :
    (center Γ).FiniteIndex := by
  classical
  obtain ⟨S, hS⟩ := Group.exists_of_isMulFG Γ
  have hC : centralizer (S : Set Γ) = center Γ := by
    rw [← centralizer_closure, hS, coe_top, centralizer_univ]
  let R (i : S) := range fun k : Γ ↦ k * i.val * k⁻¹
  have (i : S) : Finite (R i) := (hf i.val).to_subtype
  let φ (g : Γ) (i : S) : R i := ⟨g⁻¹ * i.val * g, g⁻¹, by simp⟩
  have he {g h : Γ} (heq : φ g = φ h) : (g : Γ ⧸ center Γ) = h := by
    apply QuotientGroup.eq_iff_div_mem.mpr
    rw [← hC, mem_centralizer_iff]
    intro x hx
    have he' : g⁻¹ * x * g = h⁻¹ * x * h := congrArg Subtype.val (congrFun heq ⟨x, hx⟩)
    calc
      x * (g / h) = g * (g⁻¹ * x * g) * h⁻¹ := by rw [div_eq_mul_inv]; group
      _ = (g / h) * x := by rw [he', div_eq_mul_inv]; group
  have : Finite (Γ ⧸ center Γ) := by
    apply Finite.of_injective (fun q : Γ ⧸ center Γ ↦ φ q.out)
    intro x y h
    exact x.out_eq.symm.trans ((he h).trans y.out_eq)
  exact finiteIndex_of_finite_quotient

/-- A torsion-free group whose centre has finite index is abelian. -/
theorem commutative_of_centre_finite_index [(center Γ).FiniteIndex]
    (ht : ∀ (s : Γ) (n : ℕ), n ≠ 0 → s ^ n = 1 → s = 1) (a b : Γ) : a * b = b * a := by
  let f := MonoidHom.transferCenterPow Γ
  have hi : Injective f := by
    apply (injective_iff_map_eq_one f).mpr
    intro g hg
    exact ht g (center Γ).index (center Γ).index_ne_zero_of_finite (congrArg Subtype.val hg)
  apply hi
  rw [map_mul, map_mul, mul_comm]

end TopologyByExample.TorusRigidity
