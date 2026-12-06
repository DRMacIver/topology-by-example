/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch13

/-!
# Halbeisen 13.S.sqrt2_extension_subgroup: the group G and its extension G[√2] inside Ḡ

This item is the chapter's second toy example. It works inside the group Ḡ = (ℝ⁺, ·) of positive reals and
records three facts: the group G = (ℚ⁺, ·) is a subgroup of Ḡ, the set G[√2] of positive reals of the form
p or p · √2 with p ∈ ℚ⁺ is a subgroup of Ḡ, and G[√2] extends G (its domain contains the copy of G). The
glossary renders Ḡ as `PosReal`, the copy of G as the range of `PosRat.toPosReal`, and G[√2] as
`sqrtTwoExtension`. Each claim is a theorem about that named object; "is a subgroup" is the existence of a
`Subgroup PosReal` with the given carrier. No degenerate-case hypothesis or reading choice is needed.

Not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Membership in `G[√2]`, read off the underlying real: a positive real lies in the set exactly when
its value is a positive rational `q`, or the product of such a `q` with `√2`. -/
private theorem mem_sqrtTwoExtension_iff (x : PosReal) :
    x ∈ sqrtTwoExtension ↔ ∃ q : ℚ, 0 < q ∧ (x.val = (q : ℝ) ∨ x.val = (q : ℝ) * Real.sqrt 2) := by
  constructor
  · rintro (⟨p, rfl⟩ | ⟨p, rfl⟩)
    · exact ⟨p.val, p.pos, Or.inl (by simp [PosRat.toPosReal_val])⟩
    · exact ⟨p.val, p.pos, Or.inr (by simp [PosReal.val_mul, PosRat.toPosReal_val, PosReal.sqrtTwo_val])⟩
  · rintro ⟨q, hq, h | h⟩
    · exact Set.mem_union_left _ ⟨⟨q, hq⟩, PosReal.ext (by simp [PosRat.toPosReal_val, h])⟩
    · refine Set.mem_union_right _ ⟨⟨q, hq⟩, PosReal.ext ?_⟩
      simp [PosReal.val_mul, PosRat.toPosReal_val, PosReal.sqrtTwo_val, h]

/-- Halbeisen 13.S.sqrt2_extension_subgroup. The image of the group G = (ℚ⁺, ·) under the inclusion
into Ḡ = (ℝ⁺, ·) is a subgroup of Ḡ. -/
theorem posRat_toPosReal_range_isSubgroup :
    ∃ H : Subgroup PosReal, (H : Set PosReal) = Set.range PosRat.toPosReal :=
  ⟨MonoidHom.range PosRat.toPosReal, MonoidHom.coe_range _⟩

/-- Halbeisen 13.S.sqrt2_extension_subgroup. The set G[√2] inside Ḡ is a subgroup of Ḡ. -/
theorem sqrtTwoExtension_isSubgroup :
    ∃ H : Subgroup PosReal, (H : Set PosReal) = sqrtTwoExtension := by
  refine ⟨{ carrier := sqrtTwoExtension, mul_mem' := ?_, one_mem' := ?_, inv_mem' := ?_ }, rfl⟩
  · intro x y hx hy
    rw [mem_sqrtTwoExtension_iff] at hx hy ⊢
    obtain ⟨q, hq, hx⟩ := hx
    obtain ⟨r, hr, hy⟩ := hy
    have hs : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
    rw [PosReal.val_mul]
    rcases hx with hx | hx <;> rcases hy with hy | hy <;> rw [hx, hy]
    · exact ⟨q * r, mul_pos hq hr, Or.inl (by push_cast; ring)⟩
    · exact ⟨q * r, mul_pos hq hr, Or.inr (by push_cast; ring)⟩
    · exact ⟨q * r, mul_pos hq hr, Or.inr (by push_cast; ring)⟩
    · exact ⟨2 * q * r, mul_pos (mul_pos two_pos hq) hr,
        Or.inl (by push_cast; linear_combination ((q : ℝ) * r) * hs)⟩
  · exact (mem_sqrtTwoExtension_iff 1).2 ⟨1, one_pos, Or.inl (by simp)⟩
  · intro x hx
    rw [mem_sqrtTwoExtension_iff] at hx ⊢
    obtain ⟨q, hq, hx | hx⟩ := hx
    · refine ⟨q⁻¹, inv_pos.2 hq, Or.inl ?_⟩
      simp [PosReal.val_inv, hx]
    · refine ⟨(2 * q)⁻¹, inv_pos.2 (mul_pos two_pos hq), Or.inr ?_⟩
      have hq0 : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
      have hs : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
      have key : ((q : ℝ) * Real.sqrt 2)⁻¹ = (2 * (q : ℝ))⁻¹ * Real.sqrt 2 := by
        apply inv_eq_of_mul_eq_one_right
        calc (q : ℝ) * Real.sqrt 2 * ((2 * (q : ℝ))⁻¹ * Real.sqrt 2)
            = (Real.sqrt 2 * Real.sqrt 2) * ((q : ℝ) * (2 * (q : ℝ))⁻¹) := by ring
          _ = 1 := by rw [hs]; field_simp
      rw [PosReal.val_inv, hx]
      push_cast
      exact key

/-- Halbeisen 13.S.sqrt2_extension_subgroup. The extension G[√2] contains the copy of G inside Ḡ,
so it extends G. -/
theorem range_toPosReal_subset_sqrtTwoExtension :
    Set.range PosRat.toPosReal ⊆ sqrtTwoExtension := by
  rintro _ ⟨p, rfl⟩
  exact Set.mem_union_left _ ⟨p, rfl⟩

end Halbeisen
