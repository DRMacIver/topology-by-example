/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Analysis.Real.Cardinality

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
