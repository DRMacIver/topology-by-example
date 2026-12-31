/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Cocycle
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Euler characteristic from two difference maps

Rank and nullity bound vertices minus edges plus faces using just
the two end kernels. Equality is exactness of the middle term.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Squares

open Module LinearMap

variable {V E F : Type*} [Fintype V] [Fintype E] [Fintype F]

theorem euler_counts (d : (V → Bit) →ₗ[Bit] (E → Bit)) (g : (E → Bit) →ₗ[Bit] (F → Bit))
    (h : LinearMap.range d ≤ LinearMap.ker g) :
    let χ := (Fintype.card V : ℤ) - Fintype.card E + Fintype.card F
    let b := (finrank Bit (ker d) : ℤ) + finrank Bit (ker g.dualMap)
    χ ≤ b ∧ (χ = b ↔ range d = ker g) := by
  dsimp only
  have hd := d.finrank_range_add_finrank_ker
  have he := g.finrank_range_add_finrank_ker
  have hf := g.dualMap.finrank_range_add_finrank_ker
  rw [Module.finrank_pi] at hd he
  rw [LinearMap.finrank_range_dualMap_eq_finrank_range, Subspace.dual_finrank_eq,
    Module.finrank_pi] at hf
  have hle := Submodule.finrank_mono h
  refine ⟨by omega, fun ht ↦ Submodule.eq_of_le_of_finrank_eq h (by omega), fun ht ↦ ?_⟩
  rw [ht] at hd
  omega

theorem one_dimensional {X : Type*} [AddCommGroup X] [Module Bit X]
    (A : Submodule Bit X) (f : X →ₗ[Bit] Bit)
    (h : ∀ x ∈ A, f x = 0 → x = 0) (h' : ∃ x ∈ A, f x ≠ 0) :
    finrank Bit A = 1 := by
  let g := f.comp A.subtype
  have hi : Function.Injective g := by
    apply LinearMap.ker_eq_bot.mp
    rw [eq_bot_iff]
    intro x hx
    exact Subtype.ext (h x x.property hx)
  have hs : Function.Surjective g := by
    obtain ⟨x, hx, hne⟩ := h'
    intro a
    refine ⟨(a / f x) • (⟨x, hx⟩ : A), ?_⟩
    rw [map_smul]
    exact div_mul_cancel₀ _ hne
  exact (LinearEquiv.ofBijective g ⟨hi, hs⟩).finrank_eq.trans (Module.finrank_self ..)

end TopologyByExample.FixedPointIndex.Cubical.Squares
