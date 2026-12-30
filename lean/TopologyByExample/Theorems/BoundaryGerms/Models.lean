/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Closed
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import Mathlib.Tactic.TypeStar

/-!
# Local models on the two copies

The chart dimension at every point is exactly the one at
its image, allowing Euclidean or half-space charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] [T2Space M] (D : Attachment P M)

open LocalModels

theorem specification :
    IsOpenEmbedding D.old ∧ IsClosedEmbedding D.extra ∧ IsLocalHomeomorph D.project ∧
      LeftInverse D.project D.old ∧
      ∀ m, D.project ⁻¹' {m} = insert (D.old m) (D.extra '' (D.place ⁻¹' {m})) :=
  ⟨D.old_open, D.closed_extra, D.local_homeomorph, D.section_old, D.fibre⟩

/-- Local coordinates are unchanged over each point of the base. -/
theorem model (z : D.Space) (b : Bool) (n : ℕ) :
    ModelAt b z n ↔ ModelAt b (D.project z) n := by
  obtain ⟨K, m, rfl⟩ := D.covers z
  rw [D.section_chart]
  cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] <;>
    exact ⟨At.pull (D.opened K), fun h ↦ h.push (D.opened K)⟩

theorem fixed (b : Bool) : Fixed b D.Space ↔ Fixed b M := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := h.out
    exact ⟨n, fun m ↦ (D.model _ _ _).mp (hn (D.old m))⟩
  intro h
  obtain ⟨n, hn⟩ := h.out
  exact ⟨n, fun z ↦ (D.model _ _ _).mpr (hn _)⟩

theorem variable_model (b : Bool) : Variable b D.Space ↔ Variable b M := by
  constructor
  · intro h
    refine ⟨fun m ↦ ?_⟩
    obtain ⟨n, hn⟩ := h.out (D.old m)
    exact ⟨n, (D.model _ _ _).mp hn⟩
  intro h
  refine ⟨fun z ↦ ?_⟩
  obtain ⟨n, hn⟩ := h.out (D.project z)
  exact ⟨n, (D.model _ _ _).mpr hn⟩

end Attachment

end TopologyByExample.BoundaryGerms
