/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CardinalInvariantDefinitions

/-!
# Weight below `ℵ₁` is second countability

The weight `topWeight X` is the least cardinality of a basis of `X`. Since cardinals are well
ordered and every space has a basis (its family of open sets), this least value is attained, so
`topWeight X < ℵ₁` holds exactly when `X` has a basis of cardinality at most `ℵ₀`, that is,
exactly when `X` is second countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Cardinal TopologicalSpace

universe u

/-- A space has weight below `ℵ₁` exactly when it is second countable. -/
theorem topWeight_lt_aleph_one_iff {X : Type u} [TopologicalSpace X] :
    TopologyByExample.OpenProblems.topWeight X < ℵ₁ ↔ SecondCountableTopology X := by
  rw [lt_aleph_one_iff]
  constructor
  · intro h
    have hne : {κ : Cardinal.{u} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
      ⟨_, _, isTopologicalBasis_opens, rfl⟩
    obtain ⟨B, hB, hBκ⟩ := csInf_mem hne
    have hc : B.Countable := by
      rw [← Cardinal.le_aleph0_iff_set_countable]
      exact hBκ ▸ h
    exact hB.secondCountableTopology hc
  · intro h
    obtain ⟨B, hc, -, hB⟩ := exists_countable_basis X
    have hmem : #B ∈ {κ : Cardinal.{u} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ} :=
      ⟨B, hB, rfl⟩
    exact (csInf_le' hmem).trans (Cardinal.le_aleph0_iff_set_countable.2 hc)

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
