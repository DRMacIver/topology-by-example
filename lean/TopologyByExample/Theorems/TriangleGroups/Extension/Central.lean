/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.NoExtension

/-!
# The central sign in an extension of the alternating group

Commute a lift of a double transposition with a lift of a three-cycle
permuting the involutions on the same four letters. The commutator
lifts the specified double transposition and has fourth power one.
Factoring out the central involutions now proves that the whole
central kernel has exponent dividing two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups.Extension

open Letters

variable {E : Type*} [Group E] {p : E →* Perm (Fin 17)}
  (hp : p.range = G) (hc : p.ker ≤ center E)

include hc

private theorem translate {g : E} (hg : p g = 1) (x : E) : x * g * x⁻¹ = g := by
  have h := mem_center_iff.mp (hc (MonoidHom.mem_ker.mpr hg)) x
  rw [h, mul_inv_cancel_right]

private theorem fourth {u t : E} (hu : p (u ^ 2) = 1)
    (hv : p (u * (t * u * t⁻¹)⁻¹) = a) :
    ((u * (t * u * t⁻¹)⁻¹) ^ 2) ^ 2 = 1 := by
  let v := t * u * t⁻¹
  have he : v ^ 2 = u ^ 2 := by
    unfold v
    rw [conj_pow, translate hc hu]
  have hi : u * (u * v⁻¹) * u⁻¹ = (u * v⁻¹)⁻¹ := by
    rw [← mul_assoc u, ← sq, ← he, sq, mul_inv_cancel_right, mul_inv_rev, inv_inv]
  have hz : p ((u * v⁻¹) ^ 2) = 1 := by
    rw [map_pow, show p (u * v⁻¹) = a from hv, ← order_a, pow_orderOf_eq_one]
  have hh := translate hc hz u
  rw [← conj_pow, hi, inv_pow] at hh
  rw [sq]
  exact eq_inv_iff_mul_eq_one.mp hh.symm

include hp in
theorem small_lift : ∃ g, p g = a ∧ (g ^ 2) ^ 2 = 1 := by
  let m := swap (0 : Fin 17) 7 * swap 3 11
  let n := swap (3 : Fin 17) 7 * swap 7 11
  have hm : m ∈ p.range := by
    unfold m
    rw [hp, Perm.mem_alternatingGroup, map_mul, Perm.sign_swap (by decide),
      Perm.sign_swap (by decide)]
    decide
  have hn : n ∈ p.range := by
    unfold n
    rw [hp, Perm.mem_alternatingGroup, map_mul, Perm.sign_swap (by decide),
      Perm.sign_swap (by decide)]
    decide
  obtain ⟨u, hu⟩ := hm
  obtain ⟨t, ht⟩ := hn
  have he : p (u * (t * u * t⁻¹)⁻¹) = a := by
    simp only [map_mul, map_inv, hu, ht, m, n]
    apply Equiv.ext
    decide +kernel
  refine ⟨_, he, ?_⟩
  exact fourth hc (by rw [map_pow, hu]; apply Equiv.ext; unfold m; decide +kernel) he

end TopologyByExample.TriangleGroups.Extension
