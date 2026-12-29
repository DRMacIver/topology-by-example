/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Transversal
import Mathlib.Tactic.Group

/-!
# No simultaneous vertex rotation in the fibre product

Conjugacy by an odd word can be replaced by even conjugacy after
reversing the rotation. The finite labels detect every nonzero power.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {t : Signature}

/-- Membership in a conjugate of the cyclic group at a vertex of type i. -/
@[expose] def AtVertex (t : Signature) (w : t.W) (i : Fin 3) : Prop :=
  ∃ k : ℤ, IsConj ((t.rot i).val ^ k) w

theorem reflect_rot (i : Fin 3) :
    t.s (i + 1) * (t.rot i).val * (t.s (i + 1))⁻¹ = (t.rot i).val⁻¹ := by
  change t.s (i + 1) * (t.s (i + 1) * t.s (i + 2)) * _ =
    (t.s (i + 1) * t.s (i + 2))⁻¹
  rw [cancel, mul_inv_rev, inv, inv]

theorem AtVertex.even {w : t.D} {i} (h : t.AtVertex w i) :
    ∃ k : ℤ, IsConj (t.rot i ^ k) w := by
  obtain ⟨k, h⟩ := h
  obtain ⟨a, ha⟩ := isConj_iff.mp h
  rcases Int.units_eq_one_or (t.parity a) with he | he
  · exact ⟨k, isConj_iff.mpr ⟨⟨a, he⟩, Subtype.ext ha⟩⟩
  refine ⟨-k, isConj_iff.mpr ⟨⟨a * t.s (i + 1), ?_⟩, Subtype.ext ?_⟩⟩
  · rw [MonoidHom.mem_ker, map_mul, he, parity_s]; decide
  · rw [Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_mul, Subgroup.coe_zpow]
    change a * t.s (i + 1) * (t.rot i).val ^ (-k) * (a * t.s (i + 1))⁻¹ = _
    rw [mul_inv_rev, mul_assoc a, ← mul_assoc _ (t.s (i + 1))⁻¹,
      mul_assoc a _ (t.s (i + 1))⁻¹, ← conj_zpow, reflect_rot, inv_zpow, zpow_neg, inv_inv]
    exact ha

theorem AtVertex.pow {w : t.D} {i} (h : t.AtVertex w i) :
    w ^ t.n i = 1 := by
  obtain ⟨k, hk⟩ := h.even
  obtain ⟨a, ha⟩ := isConj_iff.mp hk
  rw [← ha, conj_pow, ← zpow_natCast, ← zpow_mul, mul_comm k, zpow_mul, zpow_natCast,
    rot_pow, one_zpow, mul_one, mul_inv_cancel]

end Signature

namespace Letters

open Signature

theorem Realizes.detect {t : Signature} {x y : Perm (Fin 17)}
    (r : Realizes t x y) {w : t.D} {i} (h : t.AtVertex w i) (hw : r.hom w = 1) :
    w = 1 := by
  obtain ⟨k, hk⟩ := h.even
  obtain ⟨a, rfl⟩ := isConj_iff.mp hk
  rw [map_mul, map_mul, map_inv, map_zpow, mul_inv_eq_one, mul_eq_left,
    ← orderOf_dvd_iff_zpow_eq_one, r.order, ← r.exact_order,
    orderOf_dvd_iff_zpow_eq_one] at hw
  rw [hw, mul_one, mul_inv_cancel]


/-- No nontrivial element fixes a vertex in each of the two tilings. -/
theorem vertex_free {g : Gamma} {i j : Fin 3} (hi : first.AtVertex (one g) i)
    (hj : second.AtVertex (two g) j) : g = 1 := by
  have h₁ : first.AtVertex g.val.1 i := hi
  have h₂ : second.AtVertex g.val.2 j := hj
  have hp : first_realizes.hom g.val.1 = second_realizes.hom g.val.2 := g.property
  have h : first_realizes.hom g.val.1 = 1 := by
    apply eq_one_of_orders _ _ (Signature.disjoint i j)
    · rw [← map_pow, h₁.pow, map_one]
    · rw [hp, ← map_pow, h₂.pow, map_one]
  exact Subtype.ext (Prod.ext (first_realizes.detect h₁ h)
    (second_realizes.detect h₂ (hp.symm.trans h)))

end Letters

end TopologyByExample.TriangleGroups
