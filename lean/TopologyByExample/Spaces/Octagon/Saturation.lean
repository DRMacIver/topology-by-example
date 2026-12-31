/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Homology
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.RingTheory.Noetherian.Basic

/-!
# Torsion in a double mapping cylinder

When the right attaching map is onto on homology, classes having zero
Mayer–Vietoris boundary come from the left end alone. The relations on
that end are the images of the kernel of the right attaching map.
Saturation of this subgroup excludes torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

attribute [local instance high] Submodule.module

variable {A X Y : Type} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]
  {M N : Type} [AddCommGroup M] [AddCommGroup N] [Module ℤ M] [Module ℤ N]

/-- Torsion-freeness tested with positive integer multiples. -/
def NoTorsion (M : Type) [AddCommGroup M] := ∀ (z : M) (k : ℕ), k ≠ 0 → k • z = 0 → z = 0

theorem noTorsion_of_free [Module.Free ℤ M] : NoTorsion M := by
  intro z k hk he
  have hm : (k : ℤ) • z = 0 := by rw [natCast_zsmul, he]
  have h := (Module.isTorsionFree_iff_smul_eq_zero.mp
    (inferInstance : Module.IsTorsionFree ℤ M)) (k : ℤ) z
  exact (h ((int_smul_eq_zsmul _ _ _).trans hm)).resolve_left (by exact_mod_cast hk)

theorem free_of_injective [Module.Free ℤ N] [Module.Finite ℤ N] (f : M →ₗ[ℤ] N) (h : Injective f) :
    Module.Free ℤ M := by
  have : Module.Free ℤ (LinearMap.range f) := Module.free_of_finite_type_torsion_free'
  exact Module.Free.of_equiv (LinearEquiv.ofInjective f h).symm

namespace Bridge

variable (f : C(A, X)) (g : C(A, Y))

/-- Relations on homology at the initial end of the cylinder. -/
def relation (n : ℕ) (x : H X n) := ∃ z, hmap f n z = x ∧ hmap g n z = 0

/-- Saturation of the subgroup of relations. -/
def saturated (n : ℕ) :=
  ∀ (x : H X n) (k : ℕ), k ≠ 0 → relation f g n (k • x) → relation f g n x

theorem first_zero (n : ℕ) (x : H X n) :
    hmap (first f g) n x = 0 ↔ relation f g n x := by
  have he := exact_ends f g n x 0
  simp only [map_zero, add_zero, neg_eq_zero] at he
  exact he

theorem first_span (n : ℕ) (hg : Surjective (hmap g (n + 1)))
    (z : H (Bridge f g) (n + 1)) (hz : delta f g n z = 0) :
    ∃ x, hmap (first f g) (n + 1) x = z := by
  obtain ⟨x, y, rfl⟩ := (exact_middle f g n z).mp hz
  obtain ⟨u, rfl⟩ := hg y
  exact ⟨x + hmap f (n + 1) u, by rw [map_add, commute]⟩

theorem vanish_first (hi : Injective (hmap g 0)) (hg : Surjective (hmap g 1))
    (h : ∀ x, relation f g 1 x) : Subsingleton (H (Bridge f g) 1) := by
  have he (z : H (Bridge f g) 1) : z = 0 := by
    have hz : delta f g 0 z = 0 := hi ((delta_zero f g 0 z).2.trans (map_zero _).symm)
    obtain ⟨x, rfl⟩ := first_span f g 0 hg z hz
    exact (first_zero _ _ _ _).mpr (h x)
  exact ⟨fun x y ↦ (he x).trans (he y).symm⟩

theorem noTorsion (n : ℕ) (ha : NoTorsion (H A n))
    (hg : Surjective (hmap g (n + 1))) (hs : saturated f g (n + 1)) :
    NoTorsion (H (Bridge f g) (n + 1)) := by
  intro z k hk he
  have hz : delta f g n z = 0 := ha _ k hk (by rw [← map_nsmul, he, map_zero])
  obtain ⟨x, rfl⟩ := first_span f g n hg z hz
  rw [← map_nsmul, first_zero] at he
  exact (first_zero _ _ _ _).mpr (hs _ k hk he)

theorem delta_injective_of_span (n : ℕ) (hf : Surjective (hmap f (n + 1)))
    [Subsingleton (H Y (n + 1))] : Injective (delta f g n) := by
  rw [injective_iff_map_eq_zero]
  intro z hz
  obtain ⟨x, y, rfl⟩ := (exact_middle f g n z).mp hz
  obtain ⟨a, rfl⟩ := hf x
  rw [commute, Subsingleton.elim (hmap g _ a) 0, Subsingleton.elim y 0, map_zero, add_zero]

end Bridge

end TopologyByExample.CWOctagon
