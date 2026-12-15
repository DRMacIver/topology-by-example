/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Submetrizable

/-!
# Second countable totally separated spaces are submetrizable

Fix a countable basis `B` of a totally separated space `X`. For each pair `(U, V)` of basic open
sets that can be separated by a clopen set (`U ⊆ C`, `V ⊆ Cᶜ`), choose such a clopen set. Two
distinct points are separated by some clopen set `C`, and choosing basic sets `x ∈ U ⊆ C` and
`y ∈ V ⊆ Cᶜ` shows that one of the countably many chosen clopen sets separates them. Their
indicator functions give a continuous injection of `X` into a countable power of `Bool`, and the
topology induced by it is a coarser metrizable topology.

Main result: `TopologyByExample.SecondCountableTotallySeparated.submetrizableSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SecondCountableTotallySeparated

universe u

variable {X : Type u} [τ : TopologicalSpace X]

/-- A second countable totally separated space admits a continuous injection into a metrizable
space. -/
theorem exists_continuous_injective [SecondCountableTopology X] [TotallySeparatedSpace X] :
    ∃ (ι : Type u) (_ : Countable ι) (f : X → ι → Bool), Continuous f ∧ Function.Injective f := by
  classical
  let B := countableBasis X
  have hB : IsTopologicalBasis B := isBasis_countableBasis X
  have : Countable B := (countable_countableBasis X).to_subtype
  let P : B × B → Prop := fun p ↦
    ∃ C : Set X, IsClopen C ∧ (p.1 : Set X) ⊆ C ∧ (p.2 : Set X) ⊆ Cᶜ
  let C : B × B → Set X := fun p ↦ if h : P p then h.choose else ∅
  have hC : ∀ p, IsClopen (C p) := fun p ↦ by
    by_cases h : P p
    · simp only [C, h, dite_true]; exact h.choose_spec.1
    · simp only [C, h, dite_false]; exact isClopen_empty
  refine ⟨B × B, inferInstance, fun x p ↦ (C p).boolIndicator x,
    continuous_pi fun p ↦ (continuous_boolIndicator_iff_isClopen _).mpr (hC p), ?_⟩
  intro x y hxy
  by_contra hne
  obtain ⟨D, hD, hxD, hyD⟩ := exists_isClopen_of_totally_separated hne
  obtain ⟨U, hU, hxU, hUD⟩ := hB.exists_subset_of_mem_open hxD hD.isOpen
  obtain ⟨V, hV, hyV, hVD⟩ := hB.exists_subset_of_mem_open hyD hD.compl.isOpen
  let p : B × B := (⟨U, hU⟩, ⟨V, hV⟩)
  have hP : P p := ⟨D, hD, hUD, hVD⟩
  have hx : x ∈ C p := by
    simp only [C, hP, dite_true]; exact hP.choose_spec.2.1 hxU
  have hy : y ∉ C p := by
    simp only [C, hP, dite_true]; exact hP.choose_spec.2.2 hyV
  have := congrFun hxy p
  simp only at this
  rw [mem_iff_boolIndicator] at hx
  rw [mem_iff_boolIndicator, ← this, hx] at hy
  exact hy rfl

/-- A second countable totally separated space is submetrizable. -/
theorem submetrizableSpace [SecondCountableTopology X] [TotallySeparatedSpace X] :
    TopologyByExample.SubmetrizableSpace X := by
  obtain ⟨ι, _, f, hf, hinj⟩ := exists_continuous_injective (X := X)
  refine ⟨⟨induced f inferInstance, continuous_iff_le_induced.mp hf, ?_⟩⟩
  let _ : TopologicalSpace X := induced f inferInstance
  exact (IsEmbedding.mk ⟨rfl⟩ hinj).metrizableSpace

end TopologyByExample.SecondCountableTotallySeparated
