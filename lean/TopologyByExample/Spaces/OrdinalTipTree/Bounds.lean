/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTipTree.Levels
public import TopologyByExample.Theorems.OrdinalFibres
public import TopologyByExample.Theorems.DispersionLevels
public import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Countable dispersion and noncontractibility of the ordinal tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalTipTree

noncomputable section

open scoped unitInterval

/-- The height function has at most one exceptional level, the copy of ω₁. -/
theorem dispersion : HasCountableDispersionSet Space := by
  let u : Space → ℝ := fun x ↦ level x
  have hf (r : ℝ) (hr : r ≠ 1) : {x | u x = r}.Finite := by
    by_cases h : r ∈ Icc (0 : ℝ) 1
    · let z : I := ⟨r, h⟩
      have hz : z ≠ 1 := fun e ↦ hr (congrArg Subtype.val e)
      exact (lower_finite hz).subset fun _ hx ↦ Subtype.ext hx
    · apply Set.finite_empty.subset
      intro x hx
      exact (h ((show (level x : ℝ) = r from hx) ▸ (level x).property)).elim
  refine DispersionLevels.from_disconnected
    (show Continuous u from continuous_subtypeVal.comp continuous_level) ?_ ?_
  · exact ((countable_singleton (1 : ℝ)).dense_compl ℝ).mono fun r hr ↦ (hf r hr).countable
  · intro r
    by_cases h : r = 1
    · subst r
      exact fun S hS ↦ tips_disconnected S (fun _ hx ↦ Subtype.ext (hS hx))
    · have : Finite {x | u x = r} := (hf r h).to_subtype
      exact totallyDisconnectedSpace_subtype_iff.mp inferInstance

/-- The closed ordinal subspace prevents a contraction of the whole tree. -/
theorem not_contractible : ¬ContractibleSpace Space := by
  intro hc
  have := unique_limits
  let f : C(OmegaOne, Space) := ⟨tip, continuous_tip⟩
  apply OrdinalHomotopies.not_nullhomotopic continuous_level tips_disconnected
    (f := f) _ tip_injective ((id_nullhomotopic Space).comp_left f)
  intro z hz
  have := lower_discrete hz
  infer_instance

end

end TopologyByExample.OrdinalTipTree
