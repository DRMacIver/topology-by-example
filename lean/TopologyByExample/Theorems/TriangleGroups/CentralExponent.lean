/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.CentralLifts
public import Mathlib.GroupTheory.QuotientGroup.Basic

/-!
# Central kernels and a split involution

Factoring out the central involutions first isolates the only possible
obstruction in the lifted Carmichael relations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Set Subgroup

namespace TopologyByExample.TriangleGroups

namespace Extension

variable {E G : Type*} [Group E] [Group G] {f : E →* G}

private def two (hc : f.ker ≤ Subgroup.center E) : Subgroup E where
  carrier := {x | f x = 1 ∧ x ^ 2 = 1}
  one_mem' := by simp
  mul_mem' := by
    rintro x y ⟨hx, hx'⟩ ⟨hy, hy'⟩
    have h : Commute x y := mem_center_iff.mp (hc (MonoidHom.mem_ker.mpr hy)) _
    exact ⟨by rw [map_mul, hx, hy, one_mul], by rw [h.mul_pow, hx', hy', one_mul]⟩
  inv_mem' := by
    rintro x ⟨hx, hx'⟩
    exact ⟨by rw [map_inv, hx, inv_one], by rw [inv_pow, hx', inv_one]⟩

variable {Ω I : Type*} [DecidableEq Ω] [Finite I]

private theorem exponent_two {p : E →* Perm Ω} (hc : p.ker ≤ Subgroup.center E)
    (a : I → E) (o t : Ω) (l : I → Ω)
    (h : ∀ i, p (a i) = turn o t (l i)) (hl : Function.Injective l)
    (ho : ∀ i, l i ≠ o) (ht : ∀ i, l i ≠ t)
    (h₃ : ∀ i, a i ^ 3 = 1) (h₂ : ∀ i j, i ≠ j → (a i * a j) ^ 2 ∈ two hc)
    (gen : closure (range a) = ⊤) {g : E} (hg : p g = 1) : g ^ 2 = 1 := by
  have hz : two hc ≤ p.ker := fun _ hx ↦ hx.1
  have := normal_of_le_center (hz.trans hc)
  let q := QuotientGroup.mk' (two hc)
  let r := QuotientGroup.lift (two hc) p hz
  have hm : q g ∈ closure ((q ∘ a) '' univ) := by
    rw [image_univ, Set.range_comp, ← MonoidHom.map_closure]
    exact ⟨g, by rw [gen]; exact mem_top _, rfl⟩
  have he : q g = 1 := by
    apply carmichael_faithful r (q ∘ a) o t l (fun i ↦ h i) hl ho ht _ _
      (finite_univ : (univ : Set I).Finite) hm hg
    · intro i
      rw [Function.comp_apply, ← map_pow, h₃, map_one]
    · intro i j hij
      rw [Function.comp_apply, Function.comp_apply, ← map_mul, ← map_pow]
      exact (QuotientGroup.eq_one_iff _).mpr (h₂ i j hij)
  exact ((QuotientGroup.eq_one_iff _).mp he : g ∈ two hc).2

/-- In a perfect central extension of the alternating group, lifts with
commuting inversion tests and involutory representatives of the double
transpositions force the kernel to vanish. -/
theorem trivial_kernel {p : E →* Perm Ω} (hc : p.ker ≤ Subgroup.center E)
    (a : I → E) (o t : Ω) (l : I → Ω)
    (h : ∀ i, p (a i) = turn o t (l i)) (hl : Function.Injective l)
    (ho : ∀ i, l i ≠ o) (ht : ∀ i, l i ≠ t)
    (h₃ : ∀ i, a i ^ 3 = 1)
    (hi : ∀ i j, i ≠ j → ∃ v, v * a i * v⁻¹ = (a i)⁻¹ ∧ v * a j * v⁻¹ = (a j)⁻¹)
    (rep : ∀ i j, i ≠ j → ∃ y, p (a i * a j) = p y ∧ y ^ 2 = 1)
    (gen : closure (range a) = ⊤) {g : E} (hg : p g = 1) : g = 1 := by
  have hz (i j : I) (hij : i ≠ j) : (a i * a j) ^ 2 ∈ two hc := by
    obtain ⟨v, hvi, hvj⟩ := hi i j hij
    obtain ⟨y, hy, hyy⟩ := rep i j hij
    have hd : p ((a i * a j) ^ 2) = 1 := by rw [map_pow, hy, ← map_pow, hyy, map_one]
    exact ⟨hd, defect hc (by rwa [← map_mul, ← map_pow]) hvi hvj⟩
  refine carmichael_faithful p a o t l h hl ho ht h₃ ?_ finite_univ
    (by rw [image_univ, gen]; exact mem_top _) hg
  intro i j hij
  obtain ⟨y, hy, hyy⟩ := rep i j hij
  let z := a i * a j * y⁻¹
  have hp : p z = 1 := by unfold z; rw [map_mul, hy, map_inv, mul_inv_cancel]
  have he := exponent_two hc a o t l h hl ho ht h₃ hz gen hp
  have hzy : Commute y z := mem_center_iff.mp (hc (MonoidHom.mem_ker.mpr hp)) y
  rw [show a i * a j = z * y from (inv_mul_cancel_right _ _).symm,
    hzy.symm.mul_pow, he, hyy, mul_one]

end Extension

end TopologyByExample.TriangleGroups
