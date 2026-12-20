/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Selecting from a sequence of Borel families modulo a meagre exception

Match each row to a basic open set. After replacing entries by open sets,
a choice meeting each matched basic open set whenever possible suffices
outside the boundary of the union and the exceptions to the replacements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.LuzinPair

open Set Filter TopologicalSpace
open scoped MeasureTheory

variable {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z]

/-- One choice per row covers, up to a meagre set, all points covered
by every row. It suffices that each entry has the property of Baire. -/
theorem residual_choice_of_baire (U : ℕ → ℕ → Set Z)
    (h : ∀ n k, BaireMeasurableSet (U n k)) :
    ∃ f : ℕ → ℕ, ∀ᶠ z in residual Z, (∀ n, ∃ k, z ∈ U n k) → ∃ n, z ∈ U n (f n) := by
  obtain ⟨B, hB⟩ := exists_seq_basis Z
  choose V ho hv using fun n k ↦ (h n k).residualEq_isOpen
  have hp (n) : ∃ k : ℕ, (∃ i, (B n ∩ V n i).Nonempty) → (B n ∩ V n k).Nonempty := by
    by_cases hn : ∃ i, (B n ∩ V n i).Nonempty
    · obtain ⟨i, hi⟩ := hn
      exact ⟨i, fun _ ↦ hi⟩
    exact ⟨0, fun h ↦ (hn h).elim⟩
  choose f hf using hp
  have hx : ∀ᶠ z in residual Z, ∀ n k, z ∈ U n k ↔ z ∈ V n k :=
    eventually_countable_forall.mpr fun n ↦
      eventually_countable_forall.mpr fun k ↦ eventuallyEqSet_iff.mp (hv n k)
  have hw : IsOpen (⋃ n, V n (f n)) := isOpen_iUnion fun n ↦ ho n (f n)
  refine ⟨f, ?_⟩
  filter_upwards [hx, eventuallyEqSet_iff.mp (closure_residualEq hw.isLocallyClosed)] with z hz hc
  intro hzU
  have hcl : z ∈ closure (⋃ n, V n (f n)) := by
    apply hB.mem_closure_iff.mpr
    rintro _ ⟨n, rfl⟩ hn
    obtain ⟨i, hi⟩ := hzU n
    obtain ⟨x, hxB, hxV⟩ := hf n ⟨i, z, hn, (hz n i).mp hi⟩
    exact ⟨x, hxB, mem_iUnion.mpr ⟨n, hxV⟩⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.mp hcl)
  exact ⟨n, (hz n (f n)).mpr hn⟩

/-- A sequence of countable Borel families admits one choice per family
covering all points of their common coverage except for a meagre set. -/
theorem residual_choice (U : ℕ → ℕ → Set Z) (h : ∀ n k, MeasurableSet[borel Z] (U n k)) :
    ∃ f : ℕ → ℕ, ∀ᶠ z in residual Z, (∀ n, ∃ k, z ∈ U n k) → ∃ n, z ∈ U n (f n) := by
  borelize Z
  exact residual_choice_of_baire U fun n k ↦ (h n k).baireMeasurableSet

end TopologyByExample.LuzinPair
