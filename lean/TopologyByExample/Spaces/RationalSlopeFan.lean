/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Theorems.DispersionPoint

/-!
# A completely regular meagre space with a dispersion point

Let `F` be the Knaster–Kuratowski fan with apex `p` and write `d(z)` for the distance from `z`
to `p`. The witness is the subspace of `F × ℝ` of the points `(z, d(z) q)` with `q` rational:
countably many copies of the fan, one for each rational slope, glued along their apex
`(p, 0)`. It is metrizable, hence completely regular. Each copy is a continuous image of the fan,
so the space is connected. A connected subset missing `(p, 0)` projects to a connected subset of
`F` missing `p`, hence to one point `z ≠ p`, and its second coordinates then form a connected
subset of the countable set `d(z) ℚ`, so it has at most one point. Each copy is closed with empty
interior: near a point off the apex there are points of the same fibre with other slopes, and near
the apex there are points of another copy. So the space is meagre in itself.

The space is `TopologyByExample.RationalSlopeFan.Space`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample.KnasterKuratowski

namespace TopologyByExample.RationalSlopeFan

/-- The distance to the apex of the Knaster–Kuratowski fan. -/
noncomputable def apexDist (z : KnasterKuratowskiFan) : ℝ := dist z apexPt

/-- The distance to the apex is continuous. -/
theorem continuous_apexDist : Continuous apexDist := continuous_id.dist continuous_const

/-- Only the apex is at distance zero from the apex. -/
theorem apexDist_eq_zero {z : KnasterKuratowskiFan} : apexDist z = 0 ↔ z = apexPt := dist_eq_zero

/-- The points `(z, d(z) q)` of `F × ℝ` with `q` rational. -/
def carrier : Set (KnasterKuratowskiFan × ℝ) := {w | ∃ q : ℚ, w.2 = apexDist w.1 * q}

/-- Countably many copies of the Knaster–Kuratowski fan glued along their apex. -/
abbrev Space : Type := carrier

/-- The copy of the fan with slope `q`. -/
noncomputable def slice (q : ℚ) (z : KnasterKuratowskiFan) : Space :=
  ⟨(z, apexDist z * q), q, rfl⟩

/-- Each copy of the fan is a continuous image of the fan. -/
theorem continuous_slice (q : ℚ) : Continuous (slice q) :=
  (continuous_id.prodMk (continuous_apexDist.mul continuous_const)).subtype_mk _

/-- The common apex of the copies. -/
noncomputable def apex : Space := slice 0 apexPt

/-- All copies of the fan share their apex. -/
theorem slice_apexPt (q : ℚ) : slice q apexPt = apex := by
  apply Subtype.ext
  simp [slice, apex, apexDist]

/-- The copies of the fan cover the space. -/
theorem iUnion_range_slice : ⋃ q, range (slice q) = univ := by
  refine eq_univ_of_forall fun w ↦ mem_iUnion.2 ?_
  obtain ⟨⟨z, t⟩, q, hq⟩ := w
  exact ⟨q, z, Subtype.ext (Prod.ext rfl hq.symm)⟩

/-- The copy with slope `q` is cut out by an equation. -/
theorem range_slice (q : ℚ) :
    range (slice q) = {w : Space | (w : KnasterKuratowskiFan × ℝ).2 =
      apexDist (w : KnasterKuratowskiFan × ℝ).1 * q} := by
  ext ⟨⟨z, t⟩, r, hr⟩
  constructor
  · rintro ⟨z', h⟩
    rw [← h]
    rfl
  · intro h
    exact ⟨z, Subtype.ext (Prod.ext rfl h.symm)⟩

/-- The apex of the fan is not isolated. -/
theorem exists_ne_apexPt_of_mem_nhds {U : Set KnasterKuratowskiFan} (hU : U ∈ 𝓝 apexPt) :
    ∃ z ∈ U, z ≠ apexPt := by
  by_contra! h
  have hopen : IsOpen ({apexPt} : Set KnasterKuratowskiFan) := by
    rw [isOpen_singleton_iff_nhds_eq_pure]
    refine le_antisymm (fun s hs ↦ ?_) (pure_le_nhds _)
    exact Filter.mem_of_superset hU fun z hz ↦ (mem_singleton_iff.2 (h z hz) ▸ hs)
  have := KnasterKuratowskiFan.preconnectedSpace
  rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h' | h'
  · exact (singleton_nonempty _).ne_empty h'
  · have : toFan baseParam ∈ ({apexPt} : Set KnasterKuratowskiFan) := h' ▸ mem_univ _
    have hr : toFan baseParam ∈ range toFan := ⟨baseParam, rfl⟩
    rw [range_toFan] at hr
    exact hr this

/-- The space is connected: it is a union of connected copies of the fan sharing a point. -/
theorem preconnectedSpace : PreconnectedSpace Space := by
  have := KnasterKuratowskiFan.preconnectedSpace
  refine ⟨?_⟩
  rw [← iUnion_range_slice]
  refine isPreconnected_iUnion ⟨apex, mem_iInter.2 fun q ↦ ⟨apexPt, slice_apexPt q⟩⟩
    fun q ↦ isPreconnected_range (continuous_slice q)

/-- Removing the common apex leaves a totally disconnected set. -/
theorem isTotallyDisconnected_compl_apex : IsTotallyDisconnected ({apex}ᶜ : Set Space) := by
  intro t ht htc
  let π₁ : Space → KnasterKuratowskiFan := fun w ↦ (w : KnasterKuratowskiFan × ℝ).1
  let π₂ : Space → ℝ := fun w ↦ (w : KnasterKuratowskiFan × ℝ).2
  have hπ₁ : Continuous π₁ := continuous_fst.comp continuous_subtypeVal
  have hπ₂ : Continuous π₂ := continuous_snd.comp continuous_subtypeVal
  have hne : ∀ w ∈ t, π₁ w ≠ apexPt := by
    rintro ⟨⟨z, s⟩, q, hq⟩ hw hz
    apply ht hw
    apply Subtype.ext
    simp only [π₁] at hz
    simp only at hq
    subst hz
    simp [apex, slice, hq, apexDist]
  have h1 : (π₁ '' t).Subsingleton :=
    isTotallyDisconnected_compl_apexPt _ (by rintro _ ⟨w, hw, rfl⟩; exact hne w hw)
      (htc.image _ hπ₁.continuousOn)
  intro w hw w' hw'
  have hz : π₁ w = π₁ w' := h1 ⟨w, hw, rfl⟩ ⟨w', hw', rfl⟩
  have hcount : (π₂ '' t).Countable := by
    refine ((countable_range fun q : ℚ ↦ apexDist (π₁ w) * q)).mono ?_
    rintro _ ⟨v, hv, rfl⟩
    obtain ⟨q, hq⟩ := v.property
    refine ⟨q, ?_⟩
    simp only [π₂, π₁] at hq ⊢
    rw [hq, show (v : KnasterKuratowskiFan × ℝ).1 = (w : KnasterKuratowskiFan × ℝ).1 from
      h1 ⟨v, hv, rfl⟩ ⟨w, hw, rfl⟩]
  have h2 : (π₂ '' t).Subsingleton :=
    hcount.isTotallyDisconnected _ subset_rfl (htc.image _ hπ₂.continuousOn)
  exact Subtype.ext (Prod.ext hz (h2 ⟨w, hw, rfl⟩ ⟨w', hw', rfl⟩))

/-- Each copy of the fan is nowhere dense. -/
theorem isNowhereDense_range_slice (q : ℚ) : IsNowhereDense (range (slice q)) := by
  have hcl : IsClosed (range (slice q)) := by
    rw [range_slice]
    exact isClosed_eq (continuous_snd.comp continuous_subtypeVal)
      ((continuous_apexDist.comp (continuous_fst.comp continuous_subtypeVal)).mul
        continuous_const)
  rw [isNowhereDense_iff_forall_notMem_nhds, hcl.closure_eq]
  rintro _ ⟨z, rfl⟩ hS
  by_cases hz : z = apexPt
  · subst hz
    have hpre : slice (q + 1) ⁻¹' range (slice q) ∈ 𝓝 apexPt := by
      refine (continuous_slice (q + 1)).continuousAt.preimage_mem_nhds ?_
      rw [slice_apexPt, ← slice_apexPt q]
      exact hS
    obtain ⟨z', ⟨z'', hz''⟩, hz'⟩ := exists_ne_apexPt_of_mem_nhds hpre
    have h1 := congrArg (fun w : Space ↦ (w : KnasterKuratowskiFan × ℝ)) hz''
    simp only [slice, Prod.mk.injEq] at h1
    obtain ⟨rfl, h2⟩ := h1
    have hd : apexDist z'' ≠ 0 := fun h ↦ hz' (apexDist_eq_zero.1 h)
    have : (q : ℝ) = ((q + 1 : ℚ) : ℝ) := mul_left_cancel₀ hd h2
    push_cast at this
    linarith
  · have hd : apexDist z ≠ 0 := fun h ↦ hz (apexDist_eq_zero.1 h)
    let g : ℚ → Space := fun r ↦ ⟨(z, apexDist z * r), r, rfl⟩
    have hg : Continuous g :=
      (continuous_const.prodMk (continuous_const.mul Rat.continuous_coe_real)).subtype_mk _
    have hpre : g ⁻¹' range (slice q) ∈ 𝓝 q := hg.continuousAt.preimage_mem_nhds hS
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hpre
    obtain ⟨r, hr0, hrε⟩ := exists_rat_btwn hε
    have hmem : g (q + r) ∈ range (slice q) := hball (by
      rw [Metric.mem_ball, Rat.dist_eq]
      push_cast
      rw [add_sub_cancel_left, abs_of_pos (by exact_mod_cast hr0)]
      exact hrε)
    obtain ⟨z', hz'⟩ := hmem
    have h1 := congrArg (fun w : Space ↦ (w : KnasterKuratowskiFan × ℝ)) hz'
    simp only [slice, g, Prod.mk.injEq] at h1
    obtain ⟨rfl, h2⟩ := h1
    have : (q : ℝ) = ((q + r : ℚ) : ℝ) := mul_left_cancel₀ hd h2
    push_cast at this
    have : (0 : ℝ) < r := by exact_mod_cast hr0
    linarith

/-- The space is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  rw [← iUnion_range_slice]
  exact isMeagre_iUnion fun q ↦ (isNowhereDense_range_slice q).isMeagre

end RationalSlopeFan

end TopologyByExample
