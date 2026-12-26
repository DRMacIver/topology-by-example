/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalCardinality
import TopologyByExample.Theorems.SparseTwin007

/-!
# Separability of the powers

A dense sequence distinguishes the coordinate projections to the ordinary
interval. In the other direction apply the Hewitt–Marczewski–Pondiczery theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Cardinal

instance : SeparableSpace Space := dense_center.separableSpace embedding_center.continuous

/-- Distinct coordinates have distinct projection traces on every dense sequence. -/
theorem trace_injective {ι : Type} {u : ℕ → ι → Space} (hu : DenseRange u) :
    Function.Injective (fun i n ↦ level (u n i)) := by
  classical
  intro i j h
  by_contra he
  have ht := hu.equalizer (continuous_level.comp (continuous_apply i))
    (continuous_level.comp (continuous_apply j)) h
  let x : ι → Space := fun k ↦ center (if k = i then 0 else 1)
  have ha : level (x i) = level (x j) := congrFun ht x
  simp [x, level_center, Ne.symm he] at ha

/-- Separability holds exactly up to continuum many coordinates. -/
theorem separable_iff (ι : Type) : SeparableSpace (ι → Space) ↔ #ι ≤ 𝔠 := by
  constructor
  · intro _
    obtain ⟨u, hu⟩ := exists_dense_seq (ι → Space)
    simpa only [mk_arrow, lift_uzero, mk_nat, mk_unitInterval, continuum_power_aleph0]
      using mk_le_of_injective (trace_injective hu)
  intro h
  have he : #ι ≤ #(ℕ → Bool) := by
    simpa only [mk_arrow, lift_uzero, mk_nat, mk_bool, two_power_aleph0] using h
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp he
  exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

end TopologyByExample.DirectionalInterval
