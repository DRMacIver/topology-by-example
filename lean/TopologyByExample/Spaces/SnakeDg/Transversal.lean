/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Ramp
import Mathlib.Topology.Bases
import Mathlib.Tactic.NormNum

/-!
# Closed transversals to the vertical intervals

The closed sets meeting every vertical between the two designated
levels can be indexed by distinct elements of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval

/-- The space of branch codes. -/
abbrev Codes := ℕ → Bool

/-- The lower of the two designated levels. -/
def low : I := ⟨1 / 4, by constructor <;> norm_num⟩

/-- The upper of the two designated levels. -/
def high : I := ⟨3 / 4, by constructor <;> norm_num⟩

theorem low_lt_high : low < high := by
  change (1 : ℝ)/4 < 3 / 4
  norm_num

/-- A closed set meeting every middle vertical. -/
abbrev Transversal :=
  {j : Set (Codes × I) // IsClosed j ∧ ∀ c, ∃ t ∈ Icc low high, (c, t) ∈ j}

theorem exists_label : ∃ p : Transversal → Codes, Injective p := by
  classical
  obtain ⟨B, hB⟩ := exists_seq_basis (Codes × I)
  let p : Transversal → Codes := fun j n ↦ decide (B n ⊆ j.valᶜ)
  have hsub {j k : Transversal} (e : p j = p k) : j.valᶜ ⊆ k.valᶜ := by
    intro x hx
    obtain ⟨U, ⟨n, rfl⟩, hn, hs⟩ := hB.exists_subset_of_mem_open hx j.property.1.isOpen_compl
    have he := congrFun e n
    simp only [p, decide_eq_decide] at he
    exact he.mp hs hn
  refine ⟨p, fun _ _ e ↦ Subtype.ext ?_⟩
  exact compl_injective (Subset.antisymm (hsub e) (hsub e.symm))

/-- The unique branch code assigned to each candidate transversal. -/
def label : Transversal → Codes := exists_label.choose

theorem label_injective : Injective label := exists_label.choose_spec

end TopologyByExample.SnakeDg
