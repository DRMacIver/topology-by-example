/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.SparseTwin090`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SeparableCompression
section _Consolidated_001

/-!
# Separable metrizable compressions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Cardinal Function Set

namespace TopologyByExample

/-- Some coarser topology on the space is both separable and metrizable. -/
class SeparableCompression (X : Type*) [τ : TopologicalSpace X] : Prop where
  /-- The compression topology and its properties. -/
  exists_topology : ∃ t : TopologicalSpace X, τ ≤ t ∧ @MetrizableSpace X t ∧ @SeparableSpace X t

variable {X Y : Type*} [τ : TopologicalSpace X] [σ : TopologicalSpace Y]

namespace SeparableCompression

private theorem second_countable [MetrizableSpace X] [SeparableSpace X] :
    SecondCountableTopology X := by
  let := pseudoMetrizableSpaceUniformity X
  have := pseudoMetrizableSpaceUniformity_countably_generated X
  exact UniformSpace.secondCountable_of_separable X

private theorem of_homeomorph (e : X ≃ₜ Y) [h : SeparableCompression X] :
    SeparableCompression Y := by
  obtain ⟨t, ht, hm, hs⟩ := h.exists_topology
  let := τ
  let f : Y → X := e.symm
  have hf : Function.Injective f := e.symm.injective
  refine ⟨⟨t.induced e.symm, ?_, ?_⟩⟩
  · rw [← coinduced_le_iff_le_induced, e.symm.coinduced_eq]
    exact ht
  · let : TopologicalSpace X := t
    let : TopologicalSpace Y := t.induced f
    have he : IsEmbedding f := ⟨⟨rfl⟩, hf⟩
    have := @second_countable X t hm hs
    have := he.isInducing.secondCountableTopology
    exact ⟨he.metrizableSpace, inferInstance⟩

/-- A separable metrizable compression witnesses submetrizability. -/
theorem submetrizable [h : SeparableCompression X] : SubmetrizableSpace X := by
  obtain ⟨t, ht, hm, _⟩ := h.exists_topology
  let := τ
  exact ⟨t, ht, hm⟩

/-- A coarser topology preserves separability. -/
theorem of_separable [h : SubmetrizableSpace X] [SeparableSpace X] :
    SeparableCompression X := by
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  have hc := @continuous_id_of_le X τ t ht
  let := τ
  exact ⟨t, ht, hm, @DenseRange.separableSpace X X τ _ t id
    (@Surjective.denseRange X t X id surjective_id) hc⟩

/-- A coarser topology preserves Lindelöfness, which implies separability for metric spaces. -/
theorem of_lindelof [h : SubmetrizableSpace X] [LindelofSpace X] :
    SeparableCompression X := by
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  have hc := @continuous_id_of_le X τ t ht
  let := τ
  refine ⟨t, ht, hm, ?_⟩
  have := @LindelofSpace.of_continuous_surjective X X τ t id _ hc surjective_id
  let : TopologicalSpace X := t
  infer_instance

/-- Coding a point by the basic sets containing it gives the continuum bound. -/
theorem cardinality {Z : Type*} [TopologicalSpace Z] [h : SeparableCompression Z] :
    #Z ≤ 𝔠 := by
  obtain ⟨t, _, hm, hs⟩ := h.exists_topology
  let : TopologicalSpace Z := t
  have := @second_countable Z t hm hs
  obtain ⟨B, hB, _, hb⟩ := exists_countable_basis Z
  let : Countable B := hB.to_subtype
  let code : Z → Set B := fun x ↦ {U | x ∈ (U : Set Z)}
  have hi : Injective code := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, hu, hx, hsub⟩ := hb.mem_nhds_iff.mp (isOpen_compl_singleton.mem_nhds hne)
    exact hsub ((Set.ext_iff.mp hxy ⟨U, hu⟩).mp hx) rfl
  calc
    #Z ≤ #(Set B) := mk_le_of_injective hi
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

end SeparableCompression

/-- Existence of a separable metrizable compression is invariant under homeomorphism. -/
theorem Homeomorph.separableCompression_iff (e : X ≃ₜ Y) :
    SeparableCompression X ↔ SeparableCompression Y :=
  ⟨fun _ ↦ SeparableCompression.of_homeomorph e,
    fun _ ↦ SeparableCompression.of_homeomorph e.symm⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SubmetrizableTotallySeparated
section _Consolidated_002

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

end
end _Consolidated_002
