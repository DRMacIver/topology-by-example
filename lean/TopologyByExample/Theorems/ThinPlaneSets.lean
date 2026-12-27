/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallCovers
public import Mathlib.Analysis.Complex.Basic
import TopologyByExample.Theorems.AvoidingTranslations
import TopologyByExample.Theorems.PlaneDiamonds
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Tactic.Linarith

/-!
# Covering dimension of compact plane sets with empty interior

Small diamonds centred at lattice points meet at most two at a time.
Their gaps form a countable set. By Baire, some translate of the
pattern covers any given compact set with empty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologyByExample.PlaneGrid

namespace TopologyByExample

/-- Every compact plane set with empty interior has covering
dimension at most one. -/
theorem dimAtMostOneSpace_of_isCompact_emptyInterior {K : Set ℂ}
    (hk : IsCompact K) (he : interior K = ∅) : DimAtMostOneSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  apply dimAtMostOneSpace_of_small_covers (ι := ℤ × ℤ)
  intro δ hδ
  let r := δ / 2
  have hr : 0 < r := half_pos hδ
  have hr' : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hr.ne'
  obtain ⟨t, ht⟩ := (dense_translations_avoiding hk.isClosed he
    (fun a ↦ point a / 2 * (r : ℂ))).nonempty
  let f : K → ℂ := fun z ↦ (z.val - t) / (r : ℂ)
  have hf : Continuous f := (continuous_subtypeVal.sub continuous_const).div_const _
  refine ⟨fun a ↦ f ⁻¹' diamond a, fun a ↦ (isOpen_diamond a).preimage hf,
    fun x ↦ exists_diamond (z := f x) ?_, ?_, ?_⟩
  · intro a ha
    change (x.val - t) / (r : ℂ) = point a / 2 at ha
    have hx := (div_eq_iff hr').mp ha
    apply ht a
    rw [← hx, add_sub_cancel]
    exact x.property
  · intro a x hx y hy
    have hd : ‖f y - f x‖ < 2 := by
      rw [← sub_sub_sub_cancel_right (f y) (f x) (point a)]
      apply lt_of_le_of_lt (norm_sub_le _ _)
      have h₁ := norm_sub_lt_of_mem (a := a) (z := f y) hy
      have h₂ := norm_sub_lt_of_mem (a := a) (z := f x) hx
      linarith only [h₁, h₂]
    dsimp only [f] at hd
    rw [← sub_div, sub_sub_sub_cancel_right, norm_div, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hr, div_lt_iff₀ hr, show 2 * r = δ by dsimp only [r]; linarith] at hd
    exact (dist_eq_norm (y : ℂ) x).trans_lt hd
  · exact fun x a b c ha hb hc ↦ two_diamonds (a := a) (b := b) (c := c) (z := f x) ha hb hc

/-- The frontier of any compact plane set has dimension at most one. -/
theorem dimAtMostOneSpace_frontier {K : Set ℂ} (hk : IsCompact K) :
    DimAtMostOneSpace (frontier K) :=
  dimAtMostOneSpace_of_isCompact_emptyInterior
    (hk.of_isClosed_subset isClosed_frontier hk.isClosed.frontier_subset)
    (interior_frontier hk.isClosed)

end TopologyByExample
