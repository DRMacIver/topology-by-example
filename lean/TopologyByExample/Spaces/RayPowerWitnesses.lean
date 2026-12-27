/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerConsequences
public import TopologyByExample.Spaces.RayPowerTransitive
public import TopologyByExample.Spaces.RayPowerExamples
public import TopologyByExample.Spaces.RayPowerDispersion
public import TopologyByExample.Spaces.RayPowerThreshold
public import TopologyByExample.Spaces.RayPowerHomotopy
public import TopologyByExample.Spaces.RayPowerVariation
public import TopologyByExample.Spaces.RayPowerMoore

/-!
# Witnesses for the closed-ray powers

A complete linear order gives the fixed-point property, with
different sobriety behaviour for the extended natural numbers
and the three-element order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Topology

theorem finite_complete (s : Set (Fin 3)) : ∃ a, IsLUB s a := by
  by_cases h : s.Nonempty
  · let t := (Set.toFinite s).toFinset
    have ht : t.Nonempty := (Set.toFinite s).toFinset_nonempty.mpr h
    refine ⟨t.max' ht, fun y hy ↦ t.le_max' y ?_, fun b hb ↦ hb ?_⟩
    · exact (Set.toFinite s).mem_toFinset.mpr hy
    · exact (Set.toFinite s).mem_toFinset.mp (t.max'_mem ht)
  · rw [Set.not_nonempty_iff_eq_empty.mp h]
    exact ⟨⊥, isLUB_empty⟩

theorem finite_reverse : WellFoundedGT (Fin 3) := inferInstance

theorem extended_complete (s : Set ℕ∞) : ∃ a, IsLUB s a := complete s

theorem naturals_reverse : WellFoundedGT ℕᵒᵈ :=
  (inferInstance : WellFoundedLT ℕ)

theorem omega_reverse : WellFoundedGT OmegaOneᵒᵈ :=
  (inferInstance : WellFoundedLT OmegaOne)

end TopologyByExample.RayPowers
