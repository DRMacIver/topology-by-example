/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer004

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer005`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: FilippovPlane/Local.lean
section _Consolidated_001

/-!
# Local connectedness and separability of the resolved plane

Angular sectors form a neighborhood basis. When the angular set is an arc,
the preimage of the punctured sector is preconnected and its closure contains
the relevant arc of the center fiber. One lift of each point of a countable
dense set in the plane is dense in the resolution.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.FilippovPlane

open FilippovDiskConstructions (S1 exists_open_pathConnected_arc isOpen_planeSector
    norm_mul_unitDir oneS1 planeSector planeSector_inter_ball_nonempty unitDir_add_smul_pos)

/-- The angular neighborhood above the ball of radius `r` about `a`. -/
def sectorNbhd (a : ℂ) (A : Set S1) (r : ℝ) : Set Space :=
  {p | projection p ∈ Metric.ball a r ∧ direction a p ∈ A}

private theorem isOpen_sectorNbhd (a : ℂ) {A : Set S1} (hA : IsOpen A) (r : ℝ) :
    IsOpen (sectorNbhd a A r) :=
  (Metric.isOpen_ball.preimage continuous_projection).inter
    (hA.preimage (continuous_direction a))

private theorem mem_sectorNbhd_of_mem_planeSector {a : ℂ} {A : Set S1} {r : ℝ}
    {p : Space} (hp : projection p ∈ planeSector a A r) : p ∈ sectorNbhd a A r := by
  obtain ⟨hb, hn, hA⟩ := hp
  exact ⟨hb, (direction_eq_unitDir p a hn).symm ▸ hA⟩

/-- Every open neighborhood contains a sector neighborhood about the given point. -/
theorem exists_sectorNbhd_subset {p : Space} {U : Set Space} (hU : IsOpen U) (hp : p ∈ U) :
    ∃ (A : Set S1) (r : ℝ), IsOpen A ∧ direction (projection p) p ∈ A ∧ 0 < r ∧
      sectorNbhd (projection p) A r ⊆ U := by
  classical
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨V₁, V₂, hV₁, hV₂, hp₁, hp₂, hVsub⟩ :=
    isOpen_prod_iff.mp hU' p.val.1 p.val.2 hp
  obtain ⟨I, T, hT, hTsub⟩ := isOpen_pi_iff.mp hV₂ p.val.2 hp₂
  let a := projection p
  let A : Set S1 := if a ∈ I then T a else univ
  have hA : IsOpen A := by
    by_cases ha : a ∈ I
    · simpa [A, ha] using (hT a ha).1
    · simp [A, ha]
  have hpA : direction a p ∈ A := by
    by_cases ha : a ∈ I
    · simpa [A, ha, direction] using (hT a ha).2
    · simp [A, ha]
  let W : Set ℂ := V₁ ∩ ⋂ b ∈ I.erase a, planeSector b (T b) (dist a b + 1)
  have hWo : IsOpen W := hV₁.inter <| isOpen_biInter_finset fun b hb ↦
    isOpen_planeSector _ (hT b (Finset.mem_of_mem_erase hb)).1 _
  have haW : a ∈ W := by
    refine ⟨hp₁, mem_iInter₂.mpr fun b hb ↦ ?_⟩
    have hb' := Finset.mem_erase.mp hb
    refine ⟨Metric.mem_ball.mpr (lt_add_of_pos_right _ zero_lt_one), Ne.symm hb'.1, ?_⟩
    rw [← direction_eq_unitDir p b (Ne.symm hb'.1)]
    exact (hT b hb'.2).2
  obtain ⟨r, hr, hrW⟩ := Metric.isOpen_iff.mp hWo a haW
  refine ⟨A, r, hA, hpA, hr, fun q hq ↦ ?_⟩
  have hqW : projection q ∈ W := hrW hq.1
  apply hVsub (mk_mem_prod hqW.1 (hTsub ?_))
  intro b hb
  by_cases hba : b = a
  · subst b
    have hqA : direction a q ∈ A := hq.2
    simpa [A, show a ∈ I from hb, direction] using hqA
  · have hqSec := mem_iInter₂.mp hqW.2 b (Finset.mem_erase.mpr ⟨hba, hb⟩)
    obtain ⟨_, hn, hqT⟩ := hqSec
    change direction b q ∈ T b
    exact (direction_eq_unitDir q b hn).symm ▸ hqT

private theorem planeSector_eq_image (a : ℂ) (A : Set S1) (r : ℝ) :
    planeSector a A r =
      (fun p : ℝ × S1 ↦ a + (p.1 : ℂ) * (p.2 : ℂ)) '' (Ioo 0 r ×ˢ A) := by
  ext q
  constructor
  · rintro ⟨hq, hqa, hqA⟩
    refine ⟨(‖q - a‖, FilippovDiskConstructions.unitDir a q hqa), ⟨⟨?_, ?_⟩, hqA⟩, ?_⟩
    · exact norm_pos_iff.mpr (sub_ne_zero.mpr hqa)
    · simpa only [dist_eq_norm] using Metric.mem_ball.mp hq
    · change a + (‖q - a‖ : ℂ) * _ = q
      rw [norm_mul_unitDir]
      ring
  · rintro ⟨⟨t, u⟩, ⟨⟨ht₀, htᵣ⟩, hu⟩, rfl⟩
    obtain ⟨hne, hdir⟩ := unitDir_add_smul_pos a u ht₀
    refine ⟨?_, hne, hdir.symm ▸ hu⟩
    have hnorm : ‖(u : ℂ)‖ = 1 := by simp
    rw [Metric.mem_ball, dist_eq_norm,
      show a + (t : ℂ) * (u : ℂ) - a = (t : ℂ) * (u : ℂ) by ring,
      norm_mul, Complex.norm_real, Real.norm_of_nonneg ht₀.le, hnorm, mul_one]
    exact htᵣ

private theorem isPreconnected_planeSector (a : ℂ) {A : Set S1}
    (hA : IsPreconnected A) (r : ℝ) : IsPreconnected (planeSector a A r) := by
  rw [planeSector_eq_image]
  refine (isPreconnected_Ioo.prod hA).image _ ?_
  exact (continuous_const.add ((Complex.continuous_ofReal.comp continuous_fst).mul
    (continuous_subtypeVal.comp continuous_snd))).continuousOn

private theorem sectorNbhd_subset_closure (a : ℂ) {A : Set S1} {r : ℝ} (hr : 0 < r) :
    sectorNbhd a A r ⊆ closure (projection ⁻¹' planeSector a A r) := by
  intro p hp
  by_cases hpa : projection p = a
  · rw [mem_closure_iff]
    intro W hWo hpW
    obtain ⟨V, s, _, hpV, hs, hVsub⟩ := exists_sectorNbhd_subset hWo hpW
    rw [hpa] at hpV hVsub
    have hAV : (A ∩ V).Nonempty := ⟨direction a p, hp.2, hpV⟩
    obtain ⟨q, hq, _⟩ := planeSector_inter_ball_nonempty hAV (lt_min hr hs)
      (Metric.mem_ball_self zero_lt_one : a ∈ Metric.ball a 1)
    obtain ⟨hqBall, hqne, hqAng⟩ := hq
    let x := lift q oneS1
    have hxA : projection x ∈ planeSector a A r :=
      ⟨Metric.ball_subset_ball (min_le_left _ _) hqBall, hqne, hqAng.1⟩
    have hxV : projection x ∈ planeSector a V s :=
      ⟨Metric.ball_subset_ball (min_le_right _ _) hqBall, hqne, hqAng.2⟩
    exact ⟨x, hVsub (mem_sectorNbhd_of_mem_planeSector hxV), hxA⟩
  · apply subset_closure
    exact ⟨hp.1, hpa, direction_eq_unitDir p a hpa ▸ hp.2⟩

private theorem isPreconnected_sectorNbhd (a : ℂ) {A : Set S1}
    (hA : IsPreconnected A) {r : ℝ} (hr : 0 < r) :
    IsPreconnected (sectorNbhd a A r) :=
  (isPreconnected_preimage_projection (isPreconnected_planeSector a hA r)).subset_closure
    (fun _ h ↦ mem_sectorNbhd_of_mem_planeSector h) (sectorNbhd_subset_closure a hr)

instance : LocallyConnectedSpace Space := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro p U hpU
  obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.mp hpU
  obtain ⟨A, r, hA, hpA, hr, hAW⟩ := exists_sectorNbhd_subset hWo hpW
  obtain ⟨V, hV, hpV, hVA, hVp⟩ := exists_open_pathConnected_arc hA hpA
  have hpV' : p ∈ sectorNbhd (projection p) V r := ⟨Metric.mem_ball_self hr, hpV⟩
  exact ⟨_, (isOpen_sectorNbhd _ hV _).mem_nhds hpV',
    isPreconnected_sectorNbhd _ hVp.isConnected.isPreconnected hr,
    fun q hq ↦ hWU (hAW ⟨hq.1, hVA hq.2⟩)⟩

instance : SeparableSpace Space := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense ℂ
  let f (a : ℂ) := lift a oneS1
  refine ⟨⟨f '' D, hDc.image f, dense_iff_inter_open.mpr ?_⟩⟩
  intro U hU ⟨p, hp⟩
  obtain ⟨A, r, hA, hpA, hr, hAU⟩ := exists_sectorNbhd_subset hU hp
  have hne : (planeSector (projection p) A r).Nonempty :=
    (planeSector_inter_ball_nonempty ⟨_, hpA⟩ hr
      (Metric.mem_ball_self zero_lt_one : projection p ∈ Metric.ball (projection p) 1)).mono
      inter_subset_left
  obtain ⟨a, haS, haD⟩ := hDd.inter_open_nonempty _ (isOpen_planeSector _ hA _) hne
  exact ⟨f a, hAU (mem_sectorNbhd_of_mem_planeSector (by simpa [f] using haS)),
    mem_image_of_mem f haD⟩

end TopologyByExample.FilippovPlane

end

end _Consolidated_001
