/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.HurewiczGroupable
public import TopologyByExample.OpenProblems.Resolved.SmallHitting
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Hereditarily Hurewicz sets of reals avoid sequences

Removing a sequence of points from a set of reals leaves a set that is covered, for each of the
points, by the complements of its closed neighbourhoods. The Hurewicz property bounds how close
the remaining points come to the removed ones.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.LaverSelections

open SelectionPrinciples

/-- A Hurewicz set disjoint from a sequence of points has positive radii such that each of its
points lies in only finitely many of the corresponding intervals. -/
theorem exists_radii {Y : Set ℝ} (hY : IsHurewiczSpace Y) {z : ℕ → ℝ} (hz : ∀ i, z i ∉ Y) :
    ∃ ε : ℕ → ℝ, (∀ i, 0 < ε i) ∧ ∀ x ∈ Y, ∀ᶠ i in atTop, ε i < |x - z i| := by
  have hY' : Hurewicz Y := fun U hU hn ↦ by
    obtain ⟨F, hF, hg⟩ := hY U fun n ↦ ⟨hU n, hn n⟩
    refine ⟨fun n ↦ (hF n).1.toFinset, fun n ↦ ?_, ?_⟩
    · rw [Finite.coe_toFinset]
      exact (hF n).2
    · simpa only [Finite.coe_toFinset] using hg
  obtain ⟨b, hb⟩ := hY'.exists_bound (fun m i ↦ {x : Y | (1 / 2 : ℝ) ^ i < |x.val - z m|})
    (fun m i ↦ isOpen_lt continuous_const (continuous_subtypeVal.sub continuous_const).abs)
    fun m x ↦ ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).eventually
      (gt_mem_nhds (abs_pos.mpr (sub_ne_zero.mpr fun h : x.val = z m ↦
        hz m (h ▸ x.property))))).exists
  refine ⟨fun m ↦ (1 / 2) ^ b m, fun m ↦ by positivity, fun x hx ↦ ?_⟩
  filter_upwards [hb ⟨x, hx⟩] with m ⟨i, hi, hx'⟩
  exact (pow_le_pow_of_le_one (by norm_num) (by norm_num) hi).trans_lt hx'

/-- A hereditarily Hurewicz set of reals avoids sequences. -/
theorem avoids_of_hurewicz {X : Set ℝ} (h : ∀ Y : Set ℝ, Y ⊆ X → IsHurewiczSpace Y) :
    Avoids X := by
  intro z
  obtain ⟨ε, hε, hY⟩ := exists_radii (h (X \ range z) sdiff_subset) (z := z)
    fun i hi ↦ hi.2 (mem_range_self i)
  have hex (i : ℕ) : ∃ δ : ℝ, 0 < δ ∧ δ ≤ ε i ∧
      ∀ j ∈ Finset.range (i + 1), z j = z i ∨ δ < |z j - z i| := by
    have h1 : ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ j ∈ Finset.range (i + 1), z j = z i ∨ δ < |z j - z i| := by
      refine (eventually_all_finset _).mpr fun j _ ↦ ?_
      by_cases hj : z j = z i
      · exact Eventually.of_forall fun _ ↦ Or.inl hj
      · exact (eventually_nhdsWithin_of_eventually_nhds
          (gt_mem_nhds (abs_pos.mpr (sub_ne_zero.mpr hj)))).mono fun _ ↦ Or.inr
    have h2 : ∀ᶠ δ : ℝ in 𝓝[>] 0, δ < ε i :=
      eventually_nhdsWithin_of_eventually_nhds (gt_mem_nhds (hε i))
    obtain ⟨δ, h3, h4, h5⟩ := (h1.and (h2.and self_mem_nhdsWithin)).exists
    exact ⟨δ, h5, h4.le, h3⟩
  choose δ hδ hδε hδz using hex
  refine ⟨δ, hδ, fun x hx ↦ ?_⟩
  by_cases hxz : x ∈ range z
  · obtain ⟨j, rfl⟩ := hxz
    filter_upwards [eventually_ge_atTop j] with i hi
    exact hδz i j (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))
  · filter_upwards [hY x ⟨hx, hxz⟩] with i hi
    exact Or.inr ((hδε i).trans_lt hi)

end TopologyByExample.OpenProblems.Resolved.LaverSelections
