/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingMoreBranchLimits
public import TopologyByExample.Spaces.EscapingMoreDimension

/-!
# Large extent over countable crowded Hausdorff spaces

Enumerate the old points. Escaping ultrafilters representing the branches
give a closed discrete subset of cardinality continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology Cardinal Space

variable {X : Type} [TopologicalSpace X] [T2Space X] [PerfectSpace X] [Nonempty X]
  [Countable X] (M : Data X)

theorem continuum_limits :
    ∃ D : Set M.Space, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨x, hx⟩ := exists_surjective_nat X
  choose a ha using M.branch_escape x hx
  let f (b : ℕ → Bool) := (limit (a b) : M.Space)
  have hi : Function.Injective f := by
    intro b c he
    have h : a b = a c := Space.limit.inj he
    have hb := ha b
    rw [h] at hb
    exact M.branch_unique x hb (ha c)
  refine ⟨range f, M.branch_closed x hx ha, M.discrete_limits.mono ?_, ?_⟩
  · exact range_subset_iff.mpr fun b ↦ mem_range_self _
  rw [mk_range_eq f hi, mk_arrow, mk_nat, mk_bool, lift_id, lift_id]
  exact le_rfl

end TopologyByExample.EscapingTraces.Data
