/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalCenter
public import Mathlib.Analysis.Real.Cardinality

/-!
# Cardinalities of the powers

The central interval gives a lower bound and the three copies of the
real line give the matching upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Cardinal

private def encode : Point → ℝ ⊕ ℝ ⊕ ℝ
  | .left t => .inl t
  | .ordinary t => .inr (.inl t)
  | .right t => .inr (.inr t)

/-- The interval has cardinality continuum. -/
theorem mk_space : #Space = 𝔠 := by
  have hi : Function.Injective encode := by
    rintro (_ | _ | _) (_ | _ | _) <;> simp [encode]
  apply le_antisymm
  · have h := mk_le_of_injective (hi.comp (Subtype.val_injective (p := fun x ↦ x ∈ segment 0 1)))
    simpa only [mk_sum, lift_uzero, mk_real, continuum_add_self] using h
  simpa only [mk_unitInterval] using mk_le_of_injective embedding_center.injective

/-- The cardinality as a function of the number of factors. -/
theorem cardinality (ι : Type) : #(ι → Space) = 𝔠 ^ #ι := by
  simp only [mk_arrow, lift_uzero, mk_space]

/-- A nonempty countable power still has cardinality continuum. -/
theorem cardinality_countable (ι : Type) [Nonempty ι] [Countable ι] :
    #(ι → Space) = 𝔠 := by
  apply le_antisymm
  · rw [cardinality]
    exact (power_le_power_left aleph0_lt_continuum.ne_bot mk_le_aleph0).trans
      continuum_power_aleph0.le
  obtain ⟨i⟩ := ‹Nonempty ι›
  have hi : Function.Injective (fun p : Space ↦ fun _ : ι ↦ p) := fun _ _ h ↦ congrFun h i
  simpa only [mk_space] using mk_le_of_injective hi

/-- Infinite powers have the size of the power set of their index set. -/
theorem cardinality_infinite (ι : Type) [Infinite ι] : #(ι → Space) = 2 ^ #ι := by
  rw [cardinality, ← two_power_aleph0, ← power_mul, aleph0_mul_mk_eq]

end TopologyByExample.DirectionalInterval
