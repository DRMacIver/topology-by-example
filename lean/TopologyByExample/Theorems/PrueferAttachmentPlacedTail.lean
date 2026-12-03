/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentPlacementControl
public import TopologyByExample.Theorems.PrueferAttachmentLadder

/-!
# Compact fibre tails in the completed topology

Uniform coordinate estimates for entire moved envelopes imply neighborhood
containment in the actual completed space. Cofinal initial fibre heads then
give the same conclusion for every compact subset of the half-open fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y] {U : Set Y}
  (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
  (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
  (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c))

/-- Native target coordinates, regarded as points of the completed space. -/
def placedNative : (ℝ × ℝ) → (placedData hU e c hcont hc hzero hfix).Space :=
  fun p ↦ (placedData hU e c hcont hc hzero hfix).coordinate.symm (e.symm p)

/-- The native target-coordinate inclusion is continuous. -/
theorem continuous_placedNative : Continuous (placedNative hU e c hcont hc hzero hfix) :=
  (placedData hU e c hcont hc hzero hfix).coordinate.symm.continuous.comp
    (continuous_subtypeVal.comp e.symm.continuous)

@[simp] theorem placedNative_origin :
    placedNative hU e c hcont hc hzero hfix (0, 1) =
      (placedData hU e c hcont hc hzero hfix).fibre fibreZero := by
  apply (placedData hU e c hcont hc hzero hfix).coordinate.injective
  simp only [placedNative, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_fibre]
  change (e.symm (0, 1) : Y) = (e.symm (verticalRay fibreZero) : Y)
  rw [verticalRay_zero]

@[simp] theorem placedNative_relativeMap (p : ℝ × ℝ) :
    placedNative hU e c hcont hc hzero hfix (relativeMap c p) =
      (placedData hU e c hcont hc hzero hfix).old (e.symm p) := by
  apply (placedData hU e c hcont hc hzero hfix).coordinate.injective
  simp only [placedNative, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_old]
  change (e.symm (relativeMap c p) : Y) =
    RelativeOpenEmbedding.extend (chartSlit e c) (e.symm p)
  rw [RelativeOpenEmbedding.extend_apply_mem]
  simp only [chartSlit, Homeomorph.apply_symm_apply]

/-- Uniform coordinate control sends every point of a whole envelope into each neighborhood
of the newly inserted origin in the completed topology. -/
theorem placed_native_eventually_subset (B : ℕ → Set (ℝ × ℝ))
    (hx : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ p ∈ B n, |p.1| < ε)
    (hy : ∀ R : ℝ, ∀ᶠ n : ℕ in atTop, ∀ p ∈ B n, R ≤ p.2)
    (hflat : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
      ∀ p ∈ B n, c p.1 * (max p.2 0) ^ 2 < ε)
    {W : Set (placedData hU e c hcont hc hzero hfix).Space}
    (hW : W ∈ 𝓝 ((placedData hU e c hcont hc hzero hfix).fibre fibreZero)) :
    ∀ᶠ n : ℕ in atTop,
      (fun p : ℝ × ℝ ↦ (placedData hU e c hcont hc hzero hfix).old (e.symm p)) '' B n ⊆ W := by
  have hpre : placedNative hU e c hcont hc hzero hfix ⁻¹' W ∈ 𝓝 ((0, 1) : ℝ × ℝ) := by
    apply (continuous_placedNative hU e c hcont hc hzero hfix).continuousAt.preimage_mem_nhds
    simpa only [placedNative_origin] using hW
  filter_upwards [relativeMap_eventually_subset c hc B hx hy hflat hpre] with n hn
  rintro _ ⟨p, hp, rfl⟩
  have := hn (mem_image_of_mem (relativeMap c) hp)
  simpa only [mem_preimage, placedNative_relativeMap] using this

omit hU e c hcont hc hzero hfix in
/-- Containment for a cofinal sequence of fibre heads implies containment for every compact
subset of the half-open interval. -/
theorem compactTail_of_cofinal_heads {Z : Type*} [TopologicalSpace Z]
    (f : ℕ → Fibre → Z) (t : ℕ → Fibre) (z : Z)
    (hcofinal : ∀ s : Fibre, ∀ᶠ n : ℕ in atTop, s ≤ t n)
    (hhead : ∀ W ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, f n '' Iic (t n) ⊆ W)
    {K : Set Fibre} (hK : IsCompact K) {W : Set Z} (hW : W ∈ 𝓝 z) :
    ∀ᶠ n : ℕ in atTop, f n '' K ⊆ W := by
  obtain ⟨s, hs⟩ := compact_subset_initial hK
  filter_upwards [hcofinal s, hhead W hW] with n hn hhead_n
  exact (image_mono (hs.trans (Iic_subset_Iic.mpr hn))).trans hhead_n

omit hU e c hcont hc hzero hfix in
/-- The same compact-tail reduction allows the rank-selected subset of a ladder. -/
theorem compactTail_of_cofinal_heads_selected {Z : Type*} [TopologicalSpace Z]
    (f : ℕ → Fibre → Z) (t : ℕ → Fibre) (z : Z) (active : ℕ → Prop)
    (hcofinal : ∀ s : Fibre, ∀ᶠ n : ℕ in atTop, s ≤ t n)
    (hhead : ∀ W ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, active n → f n '' Iic (t n) ⊆ W)
    {K : Set Fibre} (hK : IsCompact K) {W : Set Z} (hW : W ∈ 𝓝 z) :
    ∀ᶠ n : ℕ in atTop, active n → f n '' K ⊆ W := by
  obtain ⟨s, hs⟩ := compact_subset_initial hK
  filter_upwards [hcofinal s, hhead W hW] with n hn hhead_n
  intro hactive
  exact (image_mono (hs.trans (Iic_subset_Iic.mpr hn))).trans (hhead_n hactive)

/-- A concrete increasing sequence of compact initial heads exhausting the half-open fibre. -/
def exhaustingHead (n : ℕ) : Fibre := fibreHalfLineOrder.symm ⟨n, Nat.cast_nonneg n⟩

/-- Every compact fibre head is eventually contained in this explicit exhaustion. -/
theorem cofinal_exhaustingHead (s : Fibre) : ∀ᶠ n : ℕ in atTop, s ≤ exhaustingHead n := by
  obtain ⟨N, hN⟩ := exists_nat_ge (fibreHalfLineOrder s : ℝ)
  filter_upwards [eventually_ge_atTop N] with n hn
  apply fibreHalfLineOrder.le_iff_le.mp
  change (fibreHalfLineOrder s : ℝ) ≤ (fibreHalfLineOrder (exhaustingHead n) : ℝ)
  simp only [exhaustingHead, OrderIso.apply_symm_apply]
  exact hN.trans (by exact_mod_cast hn)

end TopologyByExample.PrueferAttachment
