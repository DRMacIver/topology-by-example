/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Gluing

/-!
# Localizing a cylinder homeomorphism

A homeomorphism fixed at one end of a cylinder can be rescaled to act
within an arbitrarily short collar of the other end.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

/-- Actions on the bottom face can be retained while making the support
in the interval factor arbitrarily small. -/
theorem localize_cylinder {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (h : I × K ≃ₜ I × K) (ht : ∀ z, h (1, z) = (1, z)) {a : I} (ha : 0 < a) :
    ∃ e : I × K ≃ₜ I × K, (∀ x y, h (0, x) = (0, y) → e (0, x) = (0, y)) ∧
      ∀ z, a ≤ z.1 → e z = z := by
  let L := fun z : I × K ↦ (z.1 * a, z.2)
  let T := {z : I × K | a ≤ z.1}
  have : CompactSpace T := isCompact_iff_compactSpace.mp
    (isClosed_le continuous_const continuous_fst).isCompact
  have hc : Continuous L :=
    (((continuous_fst.subtypeVal).mul_const (a : ℝ)).subtype_mk _).prodMk continuous_snd
  have hi : Injective L := by
    intro x y he
    have hm : x.1 * a = y.1 * a := congrArg (Prod.fst : I × K → I) he
    have hs : (L x).2 = (L y).2 := congrArg Prod.snd he
    exact Prod.ext (Subtype.ext (mul_right_cancel₀ (unitInterval.coe_ne_zero.mpr ha.ne')
      (congrArg Subtype.val hm))) hs
  have hl : Covers L (Subtype.val : T → I × K) := by
    intro x
    rcases le_total x.1 a with hx | hx
    · let t : I := ⟨(x.1 : ℝ) / a, unitInterval.div_mem x.1.property.1 a.property.1 hx⟩
      exact .inl ⟨(t, x.2), Prod.ext (Subtype.ext
        (div_mul_cancel₀ _ (unitInterval.coe_ne_zero.mpr ha.ne'))) rfl⟩
    · exact .inr ⟨⟨x, hx⟩, rfl⟩
  have hr : Covers (L ∘ h) (Subtype.val : T → I × K) := by
    intro x
    rcases hl x with ⟨z, rfl⟩ | h'
    · exact .inl ⟨h.symm z, congrArg L (h.apply_symm_apply _)⟩
    · exact .inr h'
  have fix (x : I × K) (z : T) (he : L x = z.val) : h x = x := by
    have hl' : a ≤ x.1 * a := show a ≤ (L x).1 from he.symm ▸ z.property
    have he' := (unitInterval.eq_one_or_eq_zero_of_le_mul hl').resolve_left ha.ne'
    exact (congrArg h (Prod.ext he' rfl : x = (1, x.2))).trans
      ((ht _).trans (Prod.ext he'.symm rfl))
  have hd (x : I × K) (z : T) : L x = z.val ↔ L (h x) = z.val := by
    constructor
    · intro h'
      rwa [fix x z h']
    · intro h'
      rwa [h.injective (fix (h x) z h')] at h'
  obtain ⟨e, he, hf⟩ := glue hc hi continuous_subtypeVal Subtype.val_injective hl
    (hc.comp h.continuous) (hi.comp h.injective) continuous_subtypeVal
    Subtype.val_injective hr hd
  refine ⟨e, fun x y hxy ↦ ?_, fun z hz ↦ hf ⟨z, hz⟩⟩
  have h' := he (0, x)
  rw [comp_apply, hxy] at h'
  simpa only [L, zero_mul] using h'

end TopologyByExample.ConeSquare
