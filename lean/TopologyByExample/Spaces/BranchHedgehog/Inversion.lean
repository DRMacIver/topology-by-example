/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Compression
public import TopologyByExample.Spaces.BranchHedgehog.Failure

/-!
# Discontinuous compact-open inversion

Along the branch with constant digit one, the points at height
four ninths converge to the root and those at two thirds do not.
The single-arm compressions send the latter points to the former,
while converging to the identity in the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- The compact-open topology on the homeomorphism group of the hedgehog. -/
local instance inversionTopology : TopologicalSpace (Space ≃ₜ Space) :=
  compactOpenHomeoTopology Space

theorem presses : Tendsto press cofinite (𝓝 (Homeomorph.refl Space)) := by
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  exact fun _ hk _ hu hs ↦ eventually_maps hk hu hs

private def spine : Branch := fun _ ↦ 1
private def high : I := ⟨2 / 3, by norm_num, by norm_num⟩
private def upper (n : ℕ) := arm (cut spine n) high
private def lower (n : ℕ) := arm (cut spine n) (compress high)

private theorem pressed (n : ℕ) : lower n = press (cut spine n) (upper n) := by
  simp [lower, upper, press_arm]

private theorem detects (n : ℕ) : watch spine (upper n) = 1 / 3 := by
  rw [upper, watch_arm, along_on _ (mem_range_self _)]
  norm_num [slope, reading, high, spine]

private theorem misses (n : ℕ) : watch spine (lower n) = 0 := by
  rw [lower, watch_arm, along_on _ (mem_range_self _)]
  norm_num [slope, reading, compress_val, high, spine]

private theorem lower_converges : Tendsto lower atTop (𝓝 root) := by
  apply tendsto_root
  · intro v
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop v.length] with n hn
    have he : v ≠ cut spine n := fun e ↦ hn.ne (by simpa using congrArg List.length e)
    simp [lower, he]
  intro g
  apply tendsto_const_nhds.congr'
  by_cases he : spine = g
  · exact Eventually.of_forall fun n ↦ he ▸ (misses n).symm
  filter_upwards [almost_disjoint he] with n hn
  exact (along_off g hn _).symm

theorem not_group : ¬ CompactOpenHomeoGroup Space := by
  intro h
  have ht : Tendsto (cut spine) atTop cofinite := by
    rw [← Nat.cofinite_eq_atTop]
    exact (cut_injective spine).tendsto_cofinite
  have hi : Tendsto (fun n ↦ (press (cut spine n)).symm) atTop (𝓝 (Homeomorph.refl Space)) :=
    (h.continuous_symm.tendsto (Homeomorph.refl Space)).comp (presses.comp ht)
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hi
  let K := insert root (range lower)
  let U := {x | watch spine x < 1 / 3}
  have hu : IsOpen U := isOpen_lt (continuous_watch _) continuous_const
  have hs : K ⊆ U := by
    rintro _ (rfl | ⟨n, rfl⟩)
    · norm_num [U]
    norm_num [U, misses]
  obtain ⟨n, hn⟩ := (hi K lower_converges.isCompact_insert_range U hu (fun _ hx ↦ hs hx)).exists
  have he := hn (show lower n ∈ K from mem_insert_of_mem _ (mem_range_self _))
  change (press (cut spine n)).symm (lower n) ∈ U at he
  rw [pressed, Homeomorph.symm_apply_apply] at he
  exact (detects n).not_lt he

end TopologyByExample.BranchHedgehog
