/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaSparse
public import TopologyByExample.Spaces.HomogeneousSigmaAbsorption
import TopologyByExample.Theorems.TinyBundle019

/-!
# A deleted product inside a Σ-product

A nontrivial countable power admits a sequence converging to a point
distinct from every term. After absorbing that power one can apply
Katětov's obstruction to complete normality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {X A : Type} [TopologicalSpace X] [Nontrivial X]

/-- Vary one coordinate at a time in a countable power. -/
theorem power_sequence : ∃ y : ℕ → ℕ → X, ∃ y₀ : ℕ → X,
    Tendsto y atTop (𝓝 y₀) ∧ ∀ n, y n ≠ y₀ := by
  obtain ⟨a, z, hn⟩ := exists_pair_ne X
  refine ⟨fun n m ↦ if n = m then a else z, fun _ ↦ z, ?_, fun n he ↦ ?_⟩
  · apply tendsto_pi_nhds.mpr
    intro m
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop m] with n hn
    exact (ite_eq_right hn.ne').symm
  exact hn ((ite_eq_left (rfl : n = n)).symm.trans (congrFun he n))

theorem not_completelyNormal [Uncountable A] [T1Space X] {b : A → X} :
    ¬CompletelyNormalSpace (sigmaSet b) := by
  intro h
  have hn : ¬PerfectlyNormalSpace (sigmaSet b) :=
    fun _ ↦ not_singleton_gdelta (base b) (PerfectlyNormalSpace.closed_gdelta isClosed_singleton)
  obtain ⟨e⟩ := absorbs b ℕ
  obtain ⟨y, y₀, hy, he⟩ := power_sequence (X := X)
  exact not_completelyNormalSpace_prod hn hy he
    ((Homeomorph.prodComm _ _).trans e).isInducing.completelyNormalSpace

end TopologyByExample.HomogeneousSigma
