/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Orientation
public import Mathlib.SetTheory.Cardinal.Finite

/-!
# An integral functional on the top chains

The signed sum of coefficients is invariant under all even words.
It pairs with the orientation class to give the number of chambers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface

variable {t : Signature} (L : Surface t)

/-- Sum chamber coefficients with their orientation signs. -/
def weight : L.F₂ →ₗ[ℤ] ℤ := lin fun i ↦ sign i.out

theorem weight_atom (w : t.W) : L.weight (atom (orbitOf L.K w)) = sign w := by
  obtain ⟨k, hk⟩ := (orbitOf_eq L.K (orbitOf L.K w).out w).mp (Quotient.out_eq _)
  rw [weight, lin_atom, ← hk, sign_invariant]

theorem weight_equivariant : Equivariant L.a₂ 1 L.weight := by
  intro g z
  suffices L.weight.comp (L.a₂ g) = L.weight from DFunLike.congr_fun this z
  apply on_atoms
  intro i
  obtain ⟨w, rfl⟩ := orbitOf_surjective L.K i
  rw [LinearMap.comp_apply, weight_atom]
  change L.weight (push (perm L.K g) (atom _)) = _
  rw [push_atom]
  exact (L.weight_atom (g • w)).trans (sign_translate g w)

/-- Number of triangle chambers in the fibre, as an integer. -/
def size : ℤ := Nat.card (Orbits L.K t.W)

theorem size_pos : 0 < L.size := by
  have : Nonempty (Orbits L.K t.W) := ⟨orbitOf L.K (1 : t.W)⟩
  unfold size
  exact_mod_cast (show 0 < Nat.card (Orbits L.K t.W) from Nat.card_pos)

theorem weight_orientation : L.weight L.Ω = L.size := by
  classical
  let _ := Fintype.ofFinite (Orbits L.K t.W)
  have h : L.Ω = ∑ i : Orbits L.K t.W, sign i.out • atom i := by
    ext j
    rw [orientation_eq]
    simp [Finsupp.finsetSum_apply, Finsupp.smul_apply, atom_apply]
  rw [h, map_sum]
  simp only [weight, map_smul, lin_atom, smul_eq_mul, sign_square, Finset.sum_const,
    Finset.card_univ, size, Nat.card_eq_fintype_card, nsmul_eq_mul, mul_one]

theorem weight_top (n) : L.weight (L.top n) = L.size • n := by
  rw [top_apply, map_smul, weight_orientation, smul_eq_mul, smul_eq_mul, mul_comm]

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface
