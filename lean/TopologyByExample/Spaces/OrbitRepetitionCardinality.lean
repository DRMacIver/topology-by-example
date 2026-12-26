/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionRetraction
public import TopologyByExample.Spaces.OrbitRepetitionActions
public import Mathlib.Analysis.Real.Cardinality

/-!
# Cardinality and the size of the homeomorphism group

Even positions suffice for the lower cardinality bound. A transitive
group must have at least as many elements as the space it acts on.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open Cardinal

variable {X : Type} [TopologicalSpace X] [Nonempty (Space X)]

/-- The repeated-orbit restriction does not change the cardinality of the power. -/
theorem cardinality : #(Space X) = #X ^ ℵ₀ := by
  have he : #(Space X) = #(ℕ → X) := by
    obtain ⟨x⟩ := ‹Nonempty (Space X)›
    exact le_antisymm (mk_le_of_injective Subtype.val_injective)
      (mk_le_of_injective (embedding_interleave x).injective)
  rw [he, mk_arrow, mk_nat, lift_uzero, lift_uzero]

/-- The power has size at least continuum as soon as the factor is nontrivial. -/
theorem continuum_le [Nontrivial X] : 𝔠 ≤ #(Space X) := by
  rw [cardinality, ← two_power_aleph0]
  exact power_le_power_right (Cardinal.two_le_iff.mpr (exists_pair_ne X))

theorem not_countable [Nontrivial X] : ¬ Countable (Space X) :=
  fun h ↦ aleph0_lt_continuum.not_ge (continuum_le.trans (mk_le_aleph0_iff.mpr h))

/-- The orbit of any point is uncountable. -/
theorem uncountable_group [Nontrivial X] : ¬ CountableHomeomorphismGroup (Space X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  have := h.out
  have hs : Function.Surjective fun e : Space X ≃ₜ Space X ↦ e x :=
    (homogeneous X).out x
  exact not_countable hs.countable

/-- A nontrivial factor of size at most continuum yields exactly continuum. -/
theorem cardinality_c [Nontrivial X] (h : #X ≤ 𝔠) : #(Space X) = 𝔠 := by
  refine le_antisymm ?_ continuum_le
  rw [cardinality]
  exact (power_le_power_right h).trans continuum_power_aleph0.le

/-- A factor of size 2^𝔠 yields 2^𝔠. -/
theorem cardinality_two_c (h : #X = 2 ^ 𝔠) : #(Space X) = 2 ^ 𝔠 := by
  rw [cardinality, h, ← power_mul, mul_aleph0_eq aleph0_le_continuum]

/-- The factor embeds, so a strict lower bound on its size is inherited. -/
theorem cardinality_above_two_c (h : 2 ^ 𝔠 < #X) : 2 ^ 𝔠 < #(Space X) := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  exact h.trans_le (mk_le_of_injective (embedding_line x 0).injective)

end TopologyByExample.OrbitRepetition
