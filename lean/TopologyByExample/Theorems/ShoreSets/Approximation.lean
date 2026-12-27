/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShoreSets.Dendroid
public import TopologyByExample.Theorems.ShoreSets.Shore

/-!
# Avoiding either marked level by connected approximations

An arm whose tail is fixed can pass between opposite sides of the corresponding
fold without the central point. These truncated arms still form a dense family,
since the discarded parameter intervals tend to zero in length.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ShoreSets

/-- A compatible metric on the quotient. -/
abbrev metric : MetricSpace Space := metrizableSpaceMetric Space

/-- Remove the middle of the guaranteed fold on a modified arm. -/
def bypass (s : Index) (b : Bool) (n : ℕ) : Set Space :=
  point (tail s b n) '' Icc 0 (level b - scale n) ∪
    point (tail s b n) '' Icc (level b + scale n) 4

/-- The retained pieces join at the two identified ends of the discarded interval. -/
theorem bypass_joint (s : Index) (b : Bool) (n : ℕ) :
    point (tail s b n) (level b - scale n) = point (tail s b n) (level b + scale n) := by
  have h₁ := level_bounds b
  have h₂ := scale_pos n
  have h₃ := scale_le n
  apply (point_eq_iff (by constructor <;> linarith) (by constructor <;> linarith)).mpr
  refine Or.inr ⟨rfl, Or.inr ⟨b, by ring, ?_⟩⟩
  rw [show level b - scale n - level b = -scale n by ring, abs_neg, abs_of_pos h₂]
  exact allowed_tail s b n

/-- Each bypass is a continuum through the root, avoiding the marked height. -/
theorem bypass_spec (s : Index) (b : Bool) (n : ℕ) :
    IsCompact (bypass s b n) ∧ IsConnected (bypass s b n) ∧
      root ∈ bypass s b n ∧ Disjoint (bypass s b n) (marks b) := by
  have hf := continuous_arm (tail s b n)
  have h₁ := level_bounds b
  have h₂ := scale_pos n
  have h₃ := scale_le n
  have hl : 0 ≤ level b - scale n := by linarith
  have hr : level b + scale n ≤ 4 := by linarith
  refine ⟨(isCompact_Icc.image hf).union (isCompact_Icc.image hf), ?_,
    Or.inl ⟨0, left_mem_Icc.mpr hl, point_zero _⟩, ?_⟩
  · exact IsConnected.union
      ⟨_, ⟨_, right_mem_Icc.mpr hl, bypass_joint s b n⟩, _, left_mem_Icc.mpr hr, rfl⟩
      ((isConnected_Icc hl).image _ hf.continuousOn)
      ((isConnected_Icc hr).image _ hf.continuousOn)
  · apply Set.disjoint_left.mpr
    rintro _ (⟨t, ht, rfl⟩ | ⟨t, ht, rfl⟩) hm
    · have ht' : t ∈ Parameter := ⟨ht.1, by linarith [ht.2]⟩
      linarith [ht.2, (point_mem_marks_iff ht' b).mp hm]
    · have ht' : t ∈ Parameter := ⟨by linarith [ht.1], ht.2⟩
      linarith [ht.1, (point_mem_marks_iff ht' b).mp hm]

/-- Every open set at a point of the original arm meets one of the modified arms,
even after discarding the central part of the fold. -/
theorem exists_bypass {U : Set Space} (ho : IsOpen U) (hu : U.Nonempty) (b : Bool) :
    ∃ s n, (bypass s b n ∩ U).Nonempty := by
  obtain ⟨x, hx⟩ := hu
  obtain ⟨s, t, ht, rfl⟩ := exists_point x
  let u (n : ℕ) := if t ≤ level b then min t (level b - scale n)
    else max t (level b + scale n)
  have hlim : Tendsto u atTop (𝓝 t) := by
    by_cases he : t ≤ level b
    · simpa only [u, ite_eq_left he, sub_zero, min_eq_left he] using
        (tendsto_const_nhds (x := t)).min
          ((tendsto_const_nhds (x := level b)).sub tendsto_scale)
    · simpa only [u, ite_eq_right he, add_zero, max_eq_left (le_of_not_ge he)] using
        (tendsto_const_nhds (x := t)).max
          ((tendsto_const_nhds (x := level b)).add tendsto_scale)
  have hp : Tendsto (fun n ↦ point (tail s b n) (u n)) atTop (𝓝 (point s t)) :=
    (continuous_point.tendsto _).comp ((tendsto_tail s b).prodMk_nhds hlim)
  obtain ⟨n, hn⟩ := (hp.eventually (ho.eventually_mem hx)).exists
  refine ⟨s, n, _, ?_, hn⟩
  have hl := level_bounds b
  have he := scale_le n
  by_cases h : t ≤ level b
  · exact Or.inl ⟨_, ⟨le_min ht.1 (by linarith), min_le_right ..⟩,
      by simp only [u, ite_eq_left h]⟩
  · exact Or.inr ⟨_, ⟨le_max_right .., max_le ht.2 (by linarith)⟩,
      by simp only [u, ite_eq_right h]⟩

/-- Each marked level separately is a shore set. -/
theorem isShoreSet_marks (b : Bool) : @IsShoreSet Space metric (marks b) := by
  have : CompactSpace Space := inferInstance
  let _ := metric
  apply isShoreSet_of_common_point root
  intro U ho hu
  obtain ⟨s, n, h⟩ := exists_bypass ho hu b
  obtain ⟨hc, hp, hr, hd⟩ := bypass_spec s b n
  exact ⟨_, hc, hp, hr, hd, h⟩

end TopologyByExample.ShoreSets
