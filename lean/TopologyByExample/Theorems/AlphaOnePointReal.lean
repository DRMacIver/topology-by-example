/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Theorems.RealUltrafilters
import Mathlib.Topology.LocalAtTarget

/-!
# Hereditary realcompactness after adjoining one point

In a Tychonoff extension by one point a nonconvergent ultrafilter
misses a neighbourhood of the new point. A continuous cutoff there
extends each real coordinate without changing it on a member of the
ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint Function

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A nonconvergent ultrafilter can be cut off near one point while keeping
the value one almost everywhere for the ultrafilter. -/
private theorem cutoff [T35Space Y] {S : Set Y} (hs : Sᶜ.Subsingleton)
    (p : Ultrafilter Y) (hn : ∀ y : Y, ¬ (p : Filter Y) ≤ 𝓝 y) :
    ∃ g : Y → ℝ, Continuous g ∧ (∀ᶠ y in (p : Filter Y), g y = 1) ∧
      ∀ y ∉ S, ∀ᶠ z in 𝓝 y, g z = 0 := by
  by_cases h : ∀ y, y ∈ S
  · exact ⟨fun _ ↦ 1, continuous_const, Eventually.of_forall fun _ ↦ rfl,
      fun y hy ↦ (hy (h y)).elim⟩
  obtain ⟨w, hw⟩ := not_forall.mp h
  have hu : ∃ U ∈ 𝓝 w, U ∉ p := by
    by_contra! h
    exact hn w fun U hU ↦ h U hU
  obtain ⟨U, hU, hu⟩ := hu
  obtain ⟨V, hv, ho, hwv⟩ := mem_nhds_iff.mp hU
  obtain ⟨f, hf, hz, he⟩ := CompletelyRegularSpace.completely_regular_isOpen w V ho hwv
  let b (y : Y) : ℝ := 2 * (f y : ℝ) - 1
  have hb : Continuous b := (continuous_const.mul (continuous_subtypeVal.comp hf)).sub
    continuous_const
  refine ⟨fun y ↦ max (b y) 0, hb.max continuous_const, ?_, ?_⟩
  · have hpc : Uᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.mpr hu
    filter_upwards [hpc] with y hy
    have hfy : f y = 1 := he (fun h ↦ hy (hv h))
    simp only [b, hfy]
    change max (2 * (1 : ℝ) - 1) 0 = 1
    norm_num
  intro y hy
  have hyw : y = w := hs hy hw
  subst y
  have hbw : b w < 0 := by
    simp only [b, hz]
    change 2 * (0 : ℝ) - 1 < 0
    norm_num
  exact (hb.continuousAt.eventually (gt_mem_nhds hbw)).mono fun _ h ↦ max_eq_right h.le

/-- An open realcompact subspace missing at most one point makes the
whole Tychonoff space realcompact. -/
theorem realcompact_one_extension [RealcompactSpace X] [T35Space Y] {j : X → Y}
    (hj : IsOpenEmbedding j) (hs : (range j)ᶜ.Subsingleton) : RealcompactSpace Y := by
  apply RealcompactSpace.of_real_ultrafilters
  intro p hp
  by_contra! hn
  obtain ⟨g, hg, hgp, hgz⟩ := cutoff hs p hn
  have hr : range j ∈ p := by
    filter_upwards [hgp] with y hy
    by_contra h
    exact zero_ne_one ((mem_of_mem_nhds (hgz y h)).symm.trans hy)
  let q := p.comap hj.injective hr
  have ht : Tendsto j (q : Filter X) (p : Filter Y) := tendsto_comap
  have hq : RealConvergent (q : Filter X) := by
    intro f
    let u (y : Y) := g y * extend j f 0 y
    have hu : Continuous u := by
      rw [continuous_iff_continuousAt]
      intro y
      by_cases hy : y ∈ range j
      · obtain ⟨x, rfl⟩ := hy
        rw [← hj.continuousAt_iff]
        have he : u ∘ j = fun t ↦ g (j t) * f t := by
          ext t
          exact congrArg (g (j t) * ·) (hj.injective.extend_apply f 0 t)
        rw [he]
        exact ((hg.comp hj.continuous).mul f.continuous).continuousAt
      have he : u =ᶠ[𝓝 y] fun _ ↦ 0 := by
        filter_upwards [hgz y hy] with z hz
        change g z * extend j f 0 z = 0
        rw [hz, zero_mul]
      exact continuousAt_const.congr he.symm
    obtain ⟨r, hur⟩ := hp ⟨u, hu⟩
    refine ⟨r, (hur.comp ht).congr' ?_⟩
    filter_upwards [ht.eventually hgp] with x hx
    change g (j x) * extend j f 0 (j x) = f x
    rw [hx, one_mul, hj.injective.extend_apply]
  choose l hl using hq
  have he := RealcompactSpace.isClosedEmbedding_realEvaluation (X := X)
  have hl' : Tendsto (realEvaluation (X := X)) (q : Filter X) (𝓝 l) := tendsto_pi_nhds.mpr hl
  obtain ⟨x, rfl⟩ := he.isClosed_range.mem_of_tendsto hl'
    (Eventually.of_forall fun _ ↦ mem_range_self _)
  have hx : (q : Filter X) ≤ 𝓝 x := he.isInducing.tendsto_nhds_iff (f := id) |>.mpr hl'
  apply hn (j x)
  rw [← map_comap_of_mem (show range j ∈ (p : Filter Y) from hr)]
  exact (hj.continuous.tendsto x).mono_left hx

/-- A weakly locally compact hereditarily realcompact space retains
hereditary realcompactness after one-point compactification. -/
theorem hereditary_realcompact_onePoint [HereditarilyRealcompactSpace X]
    [WeaklyLocallyCompactSpace X] : HereditarilyRealcompactSpace (OnePoint X) := by
  have : RealcompactSpace X := realcompact_of_hereditary
  constructor
  intro S
  let j := ((↑) : X → OnePoint X)
  have : RealcompactSpace (j ⁻¹' S) := HereditarilyRealcompactSpace.out _
  apply realcompact_one_extension (OnePoint.isOpenEmbedding_coe.restrictPreimage S)
  rw [range_restrictPreimage]
  have h (a : S) (ha : a ∉ Subtype.val ⁻¹' range j) : a.val = ∞ := by
    cases a with
    | mk z hz =>
      cases z with
      | infty => rfl
      | coe y => exact (ha (mem_range_self y)).elim
  exact fun a ha b hb ↦ Subtype.ext ((h a ha).trans (h b hb).symm)

end TopologyByExample.Alpha
