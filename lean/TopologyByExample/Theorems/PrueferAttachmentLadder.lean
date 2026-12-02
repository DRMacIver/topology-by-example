/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentCharts

/-!
# A planar target for compact fibre tails

Parallel half-lines in logarithm coordinates become disjoint old fibres whose
compact initial segments converge uniformly to the new origin. The origin
disks have exactly the prescribed final-segment trace on this ladder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- Every compact subset of the half-open fibre is contained in an initial segment. -/
theorem compact_subset_initial {K : Set Fibre} (hK : IsCompact K) :
    ∃ t : Fibre, K ⊆ Iic t := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fibreZero, empty_subset _⟩
  · obtain ⟨t, ht⟩ := hK.exists_isGreatest hne
    exact ⟨t, ht.2⟩

/-- The `n`th old fibre in logarithm coordinates. -/
def ladderChart (n : ℕ) (t : Fibre) : ℝ × ℝ :=
  ((fibreHalfLine t : ℝ) - n, n)

/-- The corresponding old fibre in the completed slit attachment. -/
def ladder (n : ℕ) (t : Fibre) : Attached planeSlit := old planeSlit (ladderChart n t)

/-- The old ladder fibres are pairwise disjoint. -/
theorem ladder_injective : Function.Injective (fun p : ℕ × Fibre ↦ ladder p.1 p.2) := by
  intro p q hpq
  have hchart : ladderChart p.1 p.2 = ladderChart q.1 q.2 := Sum.inl.inj hpq
  have hn : p.1 = q.1 := by
    have := congrArg Prod.snd hchart
    dsimp [ladderChart] at this
    exact_mod_cast this
  have ht : p.2 = q.2 := by
    apply fibreHalfLine.injective
    apply Subtype.ext
    have := congrArg Prod.fst hchart
    dsimp [ladderChart] at this
    rw [hn] at this
    linarith
  exact Prod.ext hn ht

/-- The size of a ladder point is explicitly exponential in its head coordinate. -/
theorem norm_coordinate_ladder (n : ℕ) (t : Fibre) :
    ‖coordinate planeSlit (ladder n t)‖ = Real.exp ((fibreHalfLine t : ℝ) - n) := by
  change ‖Complex.exp (planeLogStrip (ladderChart n t))‖ = _
  rw [Complex.norm_exp]
  rfl

/-- The compact origin disks have exactly the final-segment trace on ladder origins. -/
theorem ladder_origin_mem_disk_iff (j n : ℕ) :
    ladder n fibreZero ∈ originDisk planeSlit (Real.exp (-(j : ℝ))) ↔ j ≤ n := by
  simp only [originDisk, mem_preimage, Metric.mem_closedBall, dist_zero_right,
    norm_coordinate_ladder]
  have hz : (fibreHalfLine fibreZero : ℝ) = 0 := by simp [fibreHalfLine, fibreZero]
  rw [hz, zero_sub, Real.exp_le_exp, neg_le_neg_iff]
  exact_mod_cast Iff.rfl

/-- Every fixed compact initial fibre segment eventually lies in every positive origin disk. -/
theorem ladder_initial_eventually_disk (t : Fibre) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ladder n '' Iic t ⊆ originDisk planeSlit ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt ((fibreHalfLine t : ℝ) - Real.log ε)
  filter_upwards [eventually_ge_atTop N] with n hn
  rintro _ ⟨s, hs, rfl⟩
  simp only [originDisk, mem_preimage, Metric.mem_closedBall, dist_zero_right,
    norm_coordinate_ladder]
  have hsn : (fibreHalfLine s : ℝ) - n < Real.log ε := by
    have hst : (fibreHalfLine s : ℝ) ≤ fibreHalfLine t := fibreHalfLineOrder.monotone hs
    have hNn : (N : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  exact ((Real.exp_lt_exp.mpr hsn).trans_eq (Real.exp_log hε)).le

/-- Compact pieces of the old ladder fibres converge uniformly to the new origin. -/
theorem ladder_compact_eventually_subset {K : Set Fibre} (hK : IsCompact K)
    {U : Set (Attached planeSlit)} (hU : U ∈ 𝓝 (origin planeSlit)) :
    ∀ᶠ n : ℕ in atTop, ladder n '' K ⊆ U := by
  obtain ⟨t, hKt⟩ := compact_subset_initial hK
  have hzero : (coordinate planeSlit).symm (0 : ℂ) = origin planeSlit := by
    apply (coordinate planeSlit).injective
    simp
  have hpre : (coordinate planeSlit).symm ⁻¹' U ∈ 𝓝 (0 : ℂ) := by
    exact (coordinate planeSlit).symm.continuous.continuousAt.preimage_mem_nhds
      (by simpa only [hzero] using hU)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hpre
  filter_upwards [ladder_initial_eventually_disk t (half_pos hε)] with n hn
  intro p hp
  have hnorm : ‖coordinate planeSlit p‖ ≤ ε / 2 := by
    have := hn (image_mono hKt hp)
    simpa only [originDisk, mem_preimage, Metric.mem_closedBall, dist_zero_right] using this
  have hmem := hball (by
    simpa only [Metric.mem_ball, dist_zero_right] using hnorm.trans_lt (half_lt_self hε))
  simpa using hmem

end TopologyByExample.PrueferAttachment
