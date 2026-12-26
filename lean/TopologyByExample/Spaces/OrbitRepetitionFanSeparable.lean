/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionFan
public import TopologyByExample.Spaces.OrbitRepetitionTruncations
public import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Theorems.SparseTwin007

/-!
# When the cone and its repetition space are separable

The weighted coordinates are continuous functions, distinguished on any
dense set. The converse uses the Hewitt–Marczewski–Pondiczery theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open Cardinal

variable (J : Type)

/-- The values of the weighted coordinates on a dense sequence separate the indices. -/
theorem fan_trace {u : ℕ → Fan J} (hu : DenseRange u) :
    Function.Injective (fun i n ↦ (u n).val.2 i) := by
  classical
  let f (i : J) (p : Fan J) := p.val.2 i
  have hc (i : J) : Continuous (f i) := (continuous_apply i).comp continuous_subtypeVal.snd
  intro i j he
  by_contra hij
  have h := hu.equalizer (hc i) (hc j) he
  let b (k : J) := decide (k = i)
  have hp := congrFun h (CantorFan.join J false (b, 1))
  simp [f, b, CantorFan.join, CantorFan.code, CantorFan.width, Ne.symm hij] at hp

/-- The sharp separability threshold for a Cantor cube cone. -/
theorem fan_separable_iff : SeparableSpace (Fan J) ↔ #J ≤ 𝔠 := by
  constructor
  · intro h
    obtain ⟨u, hu⟩ := exists_dense_seq (Fan J)
    simpa only [mk_arrow, lift_uzero, mk_nat, mk_real, continuum_power_aleph0] using
      mk_le_of_injective (fan_trace J hu)
  intro h
  have he : #J ≤ #(ℕ → Bool) := by
    simpa only [mk_arrow, lift_uzero, mk_bool, mk_nat, two_power_aleph0] using h
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp he
  have : SeparableSpace (J → Bool) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  exact (CantorFan.quotient J false).separableSpace

/-- The same threshold applies to repetitions. -/
theorem fan_repetition_separable_iff : SeparableSpace (Space (Fan J)) ↔ #J ≤ 𝔠 :=
  separable_iff.trans (fan_separable_iff J)

theorem continuum_fan_separable : SeparableSpace (Fan ℝ) :=
  (fan_separable_iff ℝ).mpr mk_real.le

theorem large_fan_not_separable : ¬ SeparableSpace (Fan (Set ℝ)) := by
  rw [fan_separable_iff, mk_set, mk_real]
  exact (cantor _).not_ge

end TopologyByExample.OrbitRepetition
