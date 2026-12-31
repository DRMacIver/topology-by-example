/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Hub
public import TopologyByExample.Theorems.LineBridges.Ray

/-!
# One-sided paths to the common point

A half-line with any chosen limit at its finite end gives a path
to the common point. At a marked coordinate we can choose either
the ordinary point or the neighbouring bridge as this limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

/-- A path supported on a single side of a single circle. -/
theorem arm_right {m : ℕ} {u : ℝ} {x : Space} {S : Set Space}
    (hl : Tendsto (fun t : ℝ ↦ old m (u + t)) (𝓝[>] 0) (𝓝 x))
    (hx : x ∈ S) (ho : hub ∈ S) (h : ∀ v > u, old m v ∈ S) :
    JoinedIn S x hub := by
  let f := Homeomorph.addLeft u
  have hc := (old_continuous m).comp f.continuous
  have ht := (to_hub m).comp (f.isClosedEmbedding.tendsto_cocompact.mono_left atTop_le_cocompact)
  apply (joined_ray hc hl ht).mono
  rintro y (rfl | rfl | ⟨t, ht, rfl⟩)
  · exact hx
  · exact ho
  exact h (u + t) (lt_add_of_pos_right _ ht)

theorem arm_left {m : ℕ} {u : ℝ} {x : Space} {S : Set Space}
    (hl : Tendsto (fun t : ℝ ↦ old m (u + t)) (𝓝[<] 0) (𝓝 x))
    (hx : x ∈ S) (ho : hub ∈ S) (h : ∀ v < u, old m v ∈ S) :
    JoinedIn S x hub := by
  let f := (Homeomorph.neg ℝ).trans (Homeomorph.addLeft u)
  have hc := (old_continuous m).comp f.continuous
  have ht := (to_hub m).comp (f.isClosedEmbedding.tendsto_cocompact.mono_left atTop_le_cocompact)
  have hn : Tendsto (fun t : ℝ ↦ -t) (𝓝[>] 0) (𝓝[<] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have h₀ : Tendsto (fun t : ℝ ↦ t) (𝓝[>] 0) (𝓝 0) :=
        tendsto_id.mono_left nhdsWithin_le_nhds
      simpa only [neg_zero] using h₀.neg
    exact eventually_mem_nhdsWithin.mono fun _ ht ↦ neg_neg_of_pos ht
  apply (joined_ray hc (hl.comp hn) ht).mono
  rintro y (rfl | rfl | ⟨t, ht, rfl⟩)
  · exact hx
  · exact ho
  exact h (u + -t) (add_lt_of_neg_right _ (neg_neg_of_pos ht))

theorem arm_old (m : ℕ) (u : ℝ) (s : Set ℝ) :
    Tendsto (fun t : ℝ ↦ old m (u + t)) (𝓝[s] 0) (𝓝 (old m u)) := by
  have hc : Continuous (fun t : ℝ ↦ old m (u + t)) :=
    (old_continuous m).comp (continuous_const.add continuous_id)
  have ht := (hc.tendsto 0).mono_left (nhdsWithin_le_nhds (s := s))
  simpa only [add_zero] using ht

theorem left_end (n : ℕ) :
    Tendsto (fun t : ℝ ↦ old (circle n) ((visit n).2 + t)) (𝓝[<] 0) (𝓝 (link n)) := by
  rw [link, row.joint_filter]
  exact le_sup_of_le_right (by rw [map_sup, map_map]; exact le_sup_left)

theorem right_end (n : ℕ) :
    Tendsto (fun t : ℝ ↦ old (circle (n + 1)) ((visit (n + 1)).2 + t))
      (𝓝[>] 0) (𝓝 (link n)) := by
  rw [link, row.joint_filter]
  exact le_sup_of_le_right (by rw [map_sup, map_map, map_map]; exact le_sup_right)

end BridgedEarring

end TopologyByExample.LineBridges
