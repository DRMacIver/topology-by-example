/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Preserve

/-!
# Automorphisms covering the identity

The alternating group acts doubly transitively. The permutation
of a source slot fixing a different target slot forces the map
between them to be trivial. The original triangle group rigidity
then makes every diagonal component inner.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv SemidirectProduct

namespace TopologyByExample.TriangleGroups.Reflected

open PermutedPower (N slot slot_apply slots)
open Letters (Gamma)

variable (F : TotalGroup ≃* TotalGroup)

/-- One component of the fibre automorphism. -/
@[expose] def entry (j : Fin 17) : N →* Gamma where
  toFun x := (F (inl x)).left j
  map_one' := by rw [map_one, map_one]; rfl
  map_mul' x y := by
    rw [map_mul, map_mul, mul_left, show (F (inl x)).right = 1 from normal F.toMonoidHom x,
      map_one]
    rfl

variable (hb : ∀ z, (F z).right = z.right)

include hb

private theorem off (i j : Fin 17) (h : i ≠ j) :
    (entry F j).comp (slot i) = 1 := by
  obtain ⟨g, hi, hj⟩ := PermutedPower.move i j h
  obtain ⟨d, hd⟩ := match_perm g
  refine PermutedPower.slot_vanish _ _ _ hi ((F (inr d)).left j) ?_
  intro x
  have hm : F (inl (φ d x)) * F (inr d) = F (inr d) * F (inl x) := by
    rw [inl_aut, map_mul, map_mul, map_inv, map_inv, inv_mul_cancel_right]
  have he := congrArg (fun z : TotalGroup ↦ z.left j) hm
  simp only [mul_left, hb, right_inr, right_inl, map_one, MulAut.one_apply, Pi.mul_apply,
    φ_apply, hd, Perm.inv_eq_iff_eq.mpr hj.symm] at he
  have eq : PermutedPower.φ g x = φ d x := by
    funext k
    rw [φ_apply, hd, PermutedPower.φ_apply]
  rw [eq, eq_mul_inv_iff_mul_eq]
  exact he

private theorem diagonal (j : Fin 17) (x : N) :
    entry F j x = entry F j (slot j (x j)) := by
  refine slots (P := fun z ↦ entry F j z = entry F j (slot j (z j)))
    (by change _ = entry F j (slot j 1); rw [map_one, map_one, map_one]) ?_ ?_ x
  · intro i a
    rw [slot_apply]
    by_cases h : i = j
    · rw [h, ite_eq_left rfl]
    rw [ite_eq_right (Ne.symm h), map_one, map_one]
    exact DFunLike.congr_fun (off F hb i j h) a
  intro a b ha h
  rw [Pi.mul_apply, map_mul, map_mul, map_mul, ha, h]

theorem inner_fibre : ∃ a : N, ∀ x : N, F (inl x) = inl (a * x * a⁻¹) := by
  have hc (j) : ∃ u, ∀ z, entry F j (slot j z) = u * z * u⁻¹ := by
    rcases Letters.trivial_or_inner ((entry F j).comp (slot j)) with h | h
    · obtain ⟨y, hy⟩ := PermutedPower.nonidentity
      obtain ⟨v, hv⟩ := F.surjective (inl (slot j y))
      have hr : v.right = 1 := (hb v).symm.trans (by rw [hv, right_inl])
      have hv' : F (inl v.left) = inl (slot j y) := by
        rw [show (inl v.left : TotalGroup) = v from SemidirectProduct.ext rfl hr.symm, hv]
      have he : entry F j v.left = y := by
        change (F (inl v.left)).left j = y
        rw [hv', left_inl, slot_apply, ite_eq_left rfl]
      exact (hy (he.symm.trans ((diagonal F hb j _).trans (DFunLike.congr_fun h _)))).elim
    exact h
  choose a ha using hc
  refine ⟨a, fun x ↦ SemidirectProduct.ext (funext fun i ↦ ?_) (normal F.toMonoidHom _)⟩
  exact (diagonal F hb i x).trans (ha _ _)

end TopologyByExample.TriangleGroups.Reflected
