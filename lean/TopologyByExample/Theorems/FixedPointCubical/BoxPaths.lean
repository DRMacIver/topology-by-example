/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.TwoBends

/-!
# The two tracks on a component of the rectangular wall

The tracks use rational coordinate levels, and their union is
connected on the frontier of the block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

/-- Closed lower path. -/
def low := lower '' Icc 0 1

/-- Closed upper path. -/
def high := upper '' Icc 0 1

theorem low_connected : IsPreconnected low :=
  isPreconnected_Icc.image _ lower_continuous.continuousOn

theorem high_connected : IsPreconnected high :=
  isPreconnected_Icc.image _ upper_continuous.continuousOn

theorem ends : start ∈ low ∩ high ∧ finish ∈ low ∩ high := by
  constructor
  · have ht : (0 : ℝ) ∈ Icc 0 1 := ⟨le_rfl, zero_le_one⟩
    exact ⟨⟨0, ht, by simp [lower, peak_le le_rfl, start]⟩,
      ⟨0, ht, by simp [upper, peak_le le_rfl, start]⟩⟩
  have ht : (1 : ℝ) ∈ Icc 0 1 := ⟨zero_le_one, le_rfl⟩
  exact ⟨⟨1, ht, by simp [lower, peak_ge le_rfl, finish]⟩,
    ⟨1, ht, by simp [upper, peak_ge le_rfl, finish]⟩⟩

theorem common (hx : x ∈ low ∩ high) : x = start ∨ x = finish := by
  obtain ⟨⟨t, ht, rfl⟩, u, hu, he⟩ := hx
  have hz : lower t 2 = 0 := rfl
  have h := (upper_on hu).2
  rw [he] at h
  rcases (lower_on ht).2 with h₁ | h₁ <;> rcases h with h₂ | h₂
  · exact .inr (eq h₁ h₂ hz)
  · exact (zero_ne_one (h₂.symm.trans h₁)).elim
  · exact (zero_ne_one (h₁.symm.trans h₂)).elim
  exact .inl (eq h₂ h₁ hz)

theorem low_rails : OnRails low := by
  filter_upwards [eventually_line one_level, eventually_line Level.zero] with h h₁ h₀ x hx
  obtain ⟨t, ht, rfl⟩ := hx
  rcases (lower_on ht).2 with h' | h'
  · refine ⟨1, all (fun _ ↦ ?_) (fun he ↦ (he rfl).elim) (fun _ ↦ h₀)⟩
    exact h'.symm ▸ h₁
  refine ⟨0, all (fun he ↦ (he rfl).elim) (fun _ ↦ ?_) (fun _ ↦ h₀)⟩
  exact h'.symm ▸ h₀

theorem wall :
    ∃ S, Sphere id S ∧ S ⊆ block.region ∧ Track S start finish low ∧
      Track S start finish high := by
  have hP : low ⊆ frontier block.region := image_subset_iff.mpr fun _ ht ↦ lower_wall ht
  have hQ : high ⊆ frontier block.region := image_subset_iff.mpr fun _ ht ↦ upper_wall ht
  have hc := low_connected.union start ends.1.1 ends.1.2 high_connected
  obtain ⟨S, hs, ht, hS⟩ :=
    block.contains (K := low ∪ high) ⟨⟨start, .inl ends.1.1⟩, hc⟩ (union_subset hP hQ)
  exact ⟨S, hs, hS, ⟨isCompact_Icc.image lower_continuous, low_connected,
    subset_union_left.trans ht, ends.1.1, ends.2.1⟩,
    ⟨isCompact_Icc.image upper_continuous, high_connected,
      subset_union_right.trans ht, ends.1.2, ends.2.2⟩⟩

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
