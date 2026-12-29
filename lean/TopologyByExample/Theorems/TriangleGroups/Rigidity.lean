/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Projection
public import TopologyByExample.Theorems.TriangleGroups.FixedLabels

/-!
# Rigidity on the labelled generators

The geometry must place two marked vertices simultaneously in the base
triangle. Once this holds the labels rule out changing either rotation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup

namespace TopologyByExample.TriangleGroups

namespace Signature

/-- At each of the first two vertices the image is a fundamental
rotation in one direction or the other. -/
@[expose] def Aligned {t : Signature} (f : t.D →* t.D) : Prop :=
  (f (t.rot 0) = t.rot 0 ∨ f (t.rot 0) = (t.rot 0)⁻¹) ∧
  (f (t.rot 1) = t.rot 1 ∨ f (t.rot 1) = (t.rot 1)⁻¹)

/-- Properties of the even triangle group needed for the fibre product. -/
structure Rigid (t : Signature) : Prop where
  /-- A perfect subgroup has no commuting nontrivial normal subgroups. -/
  normal : NoCommutingPair t.D
  /-- Every nontrivial element of finite order fixes a vertex. -/
  torsion : ∀ x : t.D, x ≠ 1 → ∀ k : ℕ, 0 < k → x ^ k = 1 → ∃ i, t.AtVertex x i
  /-- Every nontrivial endomorphism can be aligned by conjugation. -/
  marked : ∀ f : t.D →* t.D, f ≠ 1 →
    ∃ u : t.D, Aligned ((MulAut.conj u⁻¹).toMonoidHom.comp f)

theorem Rigid.trivial {s t : Signature} (h : t.Rigid)
    (hc : ∀ i j, (s.n i).Coprime (t.n j)) (f : s.D →* t.D) : f = 1 := by
  by_contra hn
  have hx := s.nontrivial_at hn 0
  have he : f (s.rot 0) ^ s.n 0 = 1 := by rw [← map_pow, rot_pow, map_one]
  obtain ⟨j, hj⟩ := h.torsion _ hx _ (lt_of_lt_of_le (by decide) (s.two _)) he
  exact hx (eq_one_of_orders he hj.pow (hc _ _))

end Signature

namespace Letters

open Signature

/-- The label kernel for the first pair detects inversion of the rotation
of order seventeen. -/
theorem first_aligned (f : first.D →* first.D) (hf : Aligned f)
    (hk : ∀ x, first_realizes.hom x = 1 → first_realizes.hom (f x) = 1) :
    f = MonoidHom.id _ := by
  have h₀ : f (first.rot 0) = first.rot 0 := by
    rcases hf.1 with h | h
    · exact h
    rw [h]
    exact inv_eq_of_mul_eq_one_right (by rw [← sq]; exact first.rot_pow 0)
  apply first.hom_ext h₀
  rcases hf.2 with h | h
  · exact h
  let x := first.rot 0
  let y := first.rot 1
  have hw := hk ((x * y * x * y * y * x * y⁻¹) ^ 39) (by
    simp only [x, y, map_pow, map_mul, map_inv, Realizes.left, Realizes.right]
    exact first_test)
  simp only [x, y, map_pow, map_mul, map_inv, h₀, h, Realizes.left, Realizes.right] at hw
  exact (first_reversed hw).elim

/-- The second kernel detects either inversion and their combination. -/
theorem second_aligned (f : second.D →* second.D) (hf : Aligned f)
    (hk : ∀ x, second_realizes.hom x = 1 → second_realizes.hom (f x) = 1) :
    f = MonoidHom.id _ := by
  let x := second.rot 0
  let y := second.rot 1
  have hw := hk ((x * y * x⁻¹ * y * y) ^ 15) (by
    simp only [x, y, map_pow, map_mul, map_inv, Realizes.left, Realizes.right]
    exact second_test)
  have hm := hk ((x * y) ^ 13) (by
    simp only [x, y, map_pow, map_mul, Realizes.left, Realizes.right]
    rw [← order_cd, pow_orderOf_eq_one])
  rcases hf.1 with h | h <;> rcases hf.2 with k | k
  · exact second.hom_ext h k
  · simp only [x, y, map_pow, map_mul, map_inv, h, k, Realizes.left, Realizes.right] at hm
    exact (mixed_second hm).elim
  · simp only [x, y, map_pow, map_mul, map_inv, h, k, Realizes.left, Realizes.right] at hm
    exact (mixed_first hm).elim
  · simp only [x, y, map_pow, map_mul, map_inv, h, k, Realizes.left, Realizes.right] at hw
    exact (second_reversed hw).elim

/-- A marked endomorphism preserving the label kernel is trivial or inner
if the label tests rule out any change to the marked generators. -/
theorem Realizes.inner {t : Signature} {x y} (r : Realizes t x y) (h : t.Rigid)
    (test : ∀ f : t.D →* t.D, Aligned f →
      (∀ z, r.hom z = 1 → r.hom (f z) = 1) → f = MonoidHom.id _)
    {f : t.D →* t.D} (hk : ∀ z, r.hom z = 1 → r.hom (f z) = 1) :
    f = 1 ∨ ∃ u, ∀ z, f z = u * z * u⁻¹ := by
  by_cases hf : f = 1
  · exact Or.inl hf
  obtain ⟨u, hu⟩ := h.marked f hf
  have he := test _ hu (by
    intro z hz
    change r.hom (u⁻¹ * f z * (u⁻¹)⁻¹) = 1
    rw [map_mul, map_mul, hk _ hz, mul_one, inv_inv, map_inv, inv_mul_cancel])
  refine Or.inr ⟨u, fun z ↦ ?_⟩
  have hz : u⁻¹ * f z * (u⁻¹)⁻¹ = z := DFunLike.congr_fun he z
  exact (by rw [inv_inv, ← mul_assoc u, mul_inv_cancel_left, mul_inv_cancel_right] :
    u * (u⁻¹ * f z * (u⁻¹)⁻¹) * u⁻¹ = f z).symm.trans
      (congrArg (fun w ↦ u * w * u⁻¹) hz)

end Letters

end TopologyByExample.TriangleGroups
