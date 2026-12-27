/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionDiscreteSize
public import TopologyByExample.Spaces.OrdinalFunctionSequenceCode
public import TopologyByExample.Spaces.OrdinalFunctionSequentialSize

/-!
# Cardinalities of ordinal function groups

The sequence bound is attained for every nondiscrete target group.
When the target is discrete, clopen fibres save the countable exponent.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G] [AddGroup G]
    [IsTopologicalAddGroup G] [MetrizableSpace G] [SeparableSpace G] [Nontrivial G]

theorem nondiscrete_size (h : ¬ DiscreteTopology G) :
    #(Space α G) = aleph α ^ ℵ₀ :=
  le_antisymm (size_upper _ _) (spike_bound α G h)

theorem small_nondiscrete (h : ¬ DiscreteTopology G) (ha : aleph α ≤ 𝔠) :
    #(Space α G) = 𝔠 :=
  (nondiscrete_size _ _ h).trans
    (power_aleph0_of_le_continuum (ofNat_lt_aleph0.le.trans (aleph0_le_aleph _)) ha)

omit [IsTopologicalAddGroup G] [SeparableSpace G] in
theorem large_size (ha : 𝔠 < aleph α) : 𝔠 < #(Space α G) :=
  ha.trans_le (size_lower _ _)

omit [IsTopologicalAddGroup G] in
theorem size_at_most : #(Space α G) ≤ 𝔠 ↔ aleph α ≤ 𝔠 := by
  refine ⟨fun h ↦ (size_lower _ _).trans h, fun ha ↦ ?_⟩
  exact (size_upper _ _).trans ((power_le_power_right ha).trans_eq continuum_power_aleph0)

theorem size_continuum :
    #(Space α G) = 𝔠 ↔ aleph α = 𝔠 ∨ aleph α ≤ 𝔠 ∧ ¬ DiscreteTopology G := by
  by_cases h : DiscreteTopology G
  · simp [discrete_size α G, h]
  rw [and_iff_left h, or_iff_right_of_imp Eq.le]
  exact ⟨fun he ↦ (size_at_most _ _).mp he.le, small_nondiscrete _ _ h⟩

theorem countable_iff : Countable (Space α G) ↔ α = 0 ∧ DiscreteTopology G := by
  rw [← mk_le_aleph0_iff]
  constructor
  · intro h
    have he := aleph_eq_aleph0.mp (le_antisymm ((size_lower _ _).trans h) (aleph0_le_aleph _))
    refine ⟨he, by_contra fun hn ↦ ?_⟩
    rw [nondiscrete_size _ _ hn, he, aleph_zero, aleph0_power_aleph0] at h
    exact aleph0_lt_continuum.not_ge h
  rintro ⟨rfl, h⟩
  rw [discrete_size, aleph_zero]

end TopologyByExample.OrdinalFunction
