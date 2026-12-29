/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Transfer

/-!
# Saturation and lifting cycles

A boundary map has saturated image if every solution modulo an
integer lifts to a solution over the integers. A second criterion
uses a map into a torsion-free group lifting the quotient map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {A B C : Type} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]

/-- The image contains every vector with a nonzero multiple in the image. -/
def Saturated (d : A →ₗ[ℤ] B) : Prop :=
  ∀ m : ℤ, m ≠ 0 → ∀ x y, d y = m • x → ∃ z, d z = x

theorem saturated_surjective {d : A →ₗ[ℤ] B} (h : Function.Surjective d) : Saturated d :=
  fun _ _ x _ _ ↦ h x

theorem saturated_quotient {d : A →ₗ[ℤ] B}
    [Module.IsTorsionFree ℤ (B ⧸ LinearMap.range d)] : Saturated d := by
  intro m hm x y he
  let q := (LinearMap.range d).mkQ
  have h : q (d y) = 0 := (Submodule.Quotient.mk_eq_zero _).mpr ⟨y, rfl⟩
  rw [he, map_smul, smul_eq_zero_iff_right hm] at h
  exact (Submodule.Quotient.mk_eq_zero _).mp h

theorem saturated_by_lift [Module.IsTorsionFree ℤ C] {d : A →ₗ[ℤ] B}
    (f : B →ₗ[ℤ] C) (p : C →ₗ[ℤ] (B ⧸ LinearMap.range d))
    (hf : ∀ x, f (d x) = 0) (hp : ∀ x, p (f x) = (LinearMap.range d).mkQ x) :
    Saturated d := by
  intro m hm x y he
  have h := hf y
  rw [he, map_smul, smul_eq_zero_iff_right hm] at h
  change x ∈ LinearMap.range d
  apply (Submodule.Quotient.mk_eq_zero _).mp
  change (LinearMap.range d).mkQ x = 0
  rw [← hp, h, map_zero]

theorem saturated_by_cycles [Module.IsTorsionFree ℤ B] {d : A →ₗ[ℤ] B}
    (h : ∀ m : ℤ, m ≠ 0 → ∀ x, reduce B m (d x) = 0 →
      ∃ y, d y = 0 ∧ reduce A m x = reduce A m y) : Saturated d := by
  intro m hm x y he
  obtain ⟨w, hw, hy⟩ := h m hm y (he.symm ▸ reduce_smul _ _)
  rw [← sub_eq_zero, ← map_sub, reduce_zero] at hy
  obtain ⟨u, hu⟩ := hy
  refine ⟨u, sub_eq_zero.mp ((smul_eq_zero_iff_right hm).mp ?_)⟩
  rw [smul_sub, ← map_smul, hu, map_sub, hw, sub_zero, he, sub_self]

variable {G S : Type} [Group G] [MulAction G S]

theorem vertical_exact {p : A →ₗ[ℤ] B} {q : B →ₗ[ℤ] C}
    (h : ∀ x, q x = 0 → ∃ y, p y = x)
    (z : Orb G S B) (hz : vertical G S q z = 0) : ∃ y, vertical G S p y = z := by
  choose y hy using fun i ↦ h (z i) (congrFun hz i)
  exact ⟨y, funext hy⟩

theorem vertical_surjective {p : A →ₗ[ℤ] B} (h : Function.Surjective p) :
    Function.Surjective (vertical G S p) := by
  intro z
  choose y hy using fun i ↦ h (z i)
  exact ⟨y, funext hy⟩

theorem vertical_injective {p : A →ₗ[ℤ] B} (h : Function.Injective p) :
    Function.Injective (vertical G S p) :=
  fun _ _ he ↦ funext fun i ↦ h (congrFun he i)

theorem vertical_zero {p : A →ₗ[ℤ] B} {q : B →ₗ[ℤ] C}
    (h : ∀ x, q (p x) = 0) (z : Orb G S A) : vertical G S q (vertical G S p z) = 0 :=
  funext fun i ↦ h (z i)

theorem vertical_reduce (m : ℤ) (x : Orb G S A) :
    vertical G S (reduce A m) x = 0 ↔ reduce (Orb G S A) m x = 0 := by
  rw [reduce_zero]
  constructor
  · intro h
    choose y hy using fun i ↦ (reduce_zero m (x i)).mp (congrFun h i)
    exact ⟨y, funext hy⟩
  rintro ⟨y, rfl⟩
  exact funext fun i ↦ reduce_smul m (y i)

theorem vertical_reduce_eq (m : ℤ) (x y : Orb G S A) :
    vertical G S (reduce A m) x = vertical G S (reduce A m) y ↔
      reduce (Orb G S A) m x = reduce (Orb G S A) m y := by
  rw [← sub_eq_zero, ← map_sub, vertical_reduce, map_sub, sub_eq_zero]

theorem reduce_equivariant (a : Rep G A) (m : ℤ) :
    Equivariant a (reduced a m) (reduce A m) := fun _ _ ↦ rfl

end TopologyByExample.TriangleGroups.Dual.Twisted
