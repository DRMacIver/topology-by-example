/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupCompactOpen

/-!
# The exact homeomorphism group of the splitting rational subspaces

All translations and nonzero rational dilations act on a rational
subspace. On the splitting higher dimensional examples these generate
the entire homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open CDHBernstein

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] {X : Set V}

/-- Rational scalar-affine maps restrict to self-homeomorphisms of
any rational subspace. -/
theorem restrict (ha : Additive X) (hc : RationalClosed X) {q : ℚ} (hq : q ≠ 0)
    {b : V} (hb : b ∈ X) :
    ∃ h : X ≃ₜ X, ∀ x : X, (h x).val = (q : ℝ) • x.val + b := by
  obtain ⟨H, rfl⟩ := ha
  have hn : (q : ℝ) ≠ 0 := Rat.cast_ne_zero.mpr hq
  let h : H ≃ₜ H :=
    { toFun x := ⟨(q : ℝ) • x.val + b, H.add_mem (hc q _ x.property) hb⟩
      invFun y := ⟨((q⁻¹ : ℚ) : ℝ) • (y.val - b), hc q⁻¹ _ (H.sub_mem y.property hb)⟩
      left_inv x := Subtype.ext (by
        change ((q⁻¹ : ℚ) : ℝ) • ((q : ℝ) • x.val + b - b) = x.val
        rw [Rat.cast_inv, add_sub_cancel_right, inv_smul_smul₀ hn])
      right_inv y := Subtype.ext (by
        change (q : ℝ) • (((q⁻¹ : ℚ) : ℝ) • (y.val - b)) + b = y.val
        rw [Rat.cast_inv, smul_inv_smul₀ hn, sub_add_cancel])
      continuous_toFun :=
        ((continuous_subtypeVal.const_smul _).add continuous_const).subtype_mk _
      continuous_invFun :=
        ((continuous_subtypeVal.sub continuous_const).const_smul _).subtype_mk _ }
  exact ⟨h, fun _ ↦ rfl⟩

/-- On a splitting Bernstein rational subspace in higher dimension,
the homeomorphisms are exactly the translations followed or preceded
by nonzero rational dilations. -/
theorem classification [CompleteSpace V] [Nontrivial V] [SeparableSpace V]
    (hx : Bernstein X) (ha : Additive X) (hc : RationalClosed X)
    (ho : Splits X) (hr : 1 < Module.rank ℝ V) (f : X → V) :
    (∃ h : X ≃ₜ X, ∀ x : X, f x = (h x).val) ↔
      ∃ q : ℚ, q ≠ 0 ∧ ∃ b ∈ X, ∀ x : X, f x = (q : ℝ) • x.val + b := by
  constructor
  · rintro ⟨h, he⟩
    obtain ⟨q, hq, b, hb⟩ := affine hx ho hr h
    obtain ⟨H, hH⟩ := ha
    have hz : (0 : V) ∈ X := hH ▸ H.zero_mem
    have h₀ : (h ⟨0, hz⟩).val = b := by rw [hb]; simp
    exact ⟨q, hq, b, h₀ ▸ (h ⟨0, hz⟩).property, fun x ↦ (he x).trans (hb x)⟩
  · rintro ⟨q, hq, b, hb, he⟩
    obtain ⟨h, hh⟩ := restrict ha hc hq hb
    exact ⟨h, fun x ↦ (he x).trans (hh x).symm⟩

end TopologyByExample.BernsteinGroup
