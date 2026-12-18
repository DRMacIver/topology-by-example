/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Cardinals.TinyBundle006
import TopologyByExample.Theorems.CompactNetworkTests

/-!
# Second countable neighbourhoods in core-compact spaces

Within a pseudometrizable open set, every set way below it is totally bounded for
any compatible pseudometric. This gives second countable neighbourhoods and, in
weakly Lindelöf spaces, a countable π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A subset way below a pseudometrizable open set is second countable. -/
theorem WayBelowOpen.secondCountable_of_pseudoMetrizable {V U : Set X}
    (h : WayBelowOpen V U) (hu : IsOpen U) [PseudoMetrizableSpace U] :
    SecondCountableTopology V := by
  let := pseudoMetrizableSpacePseudoMetric U
  let S := ((↑) : U → X) ⁻¹' V
  have hb : TotallyBounded S := by
    refine Metric.totallyBounded_iff.mpr fun ε he ↦ ?_
    let B (y : U) := ((↑) : U → X) '' Metric.ball y ε
    have hcov : U ⊆ ⋃₀ range B := by
      intro x hx
      let y : U := ⟨x, hx⟩
      exact mem_sUnion.mpr ⟨B y, mem_range_self _, y, Metric.mem_ball_self he, rfl⟩
    obtain ⟨F, hF, hfin, hV⟩ := h.2 (range B)
      (forall_mem_range.mpr fun _ ↦ hu.isOpenMap_subtypeVal _ Metric.isOpen_ball) hcov
    obtain ⟨t, _, ht, hcov'⟩ := (Set.exists_subset_image_finite_and (f := B) (s := univ)
      (p := fun T ↦ V ⊆ ⋃₀ T)).mp ⟨F, by rwa [image_univ], hfin, hV⟩
    refine ⟨t, ht, fun x hx ↦ ?_⟩
    obtain ⟨_, ⟨y, hy, rfl⟩, z, hz, hzx⟩ := mem_sUnion.mp (hcov' hx)
    exact mem_iUnion₂.mpr ⟨y, hy, (Subtype.ext hzx : z = x) ▸ hz⟩
  have := hb.isSeparable.secondCountableTopology
  exact ((IsEmbedding.inclusion h.1).codRestrict S fun x ↦ x.property).secondCountableTopology

variable [CoreCompactSpace X] [LocallyPseudoMetrizableSpace X]

/-- Each point of a core-compact locally pseudometrizable space has a second countable
open neighbourhood. -/
theorem exists_open_secondCountable_of_coreCompact_locallyPseudoMetrizable (x : X) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ SecondCountableTopology V := by
  obtain ⟨S, hs, hm⟩ := LocallyPseudoMetrizableSpace.out x
  have : PseudoMetrizableSpace (interior S) :=
    (IsEmbedding.inclusion interior_subset).isInducing.pseudoMetrizableSpace
  obtain ⟨V, hv, hx, h⟩ := CoreCompactSpace.exists_wayBelowOpen (interior S)
    isOpen_interior x (mem_interior_iff_mem_nhds.mpr hs)
  exact ⟨V, hv, hx, h.secondCountable_of_pseudoMetrizable isOpen_interior⟩

/-- Weak Lindelöfness gives a countable π-base by separability and first countability. -/
theorem countablePiWeight_of_coreCompact_locallyPseudoMetrizable_weaklyLindelof
    [WeaklyLindelofSpace X] : CountablePiWeight X := by
  have : SeparableSpace X := WeaklyLindelofSpace.separable_of_separable_nhds fun x ↦ by
    obtain ⟨V, hv, hx, hc⟩ := exists_open_secondCountable_of_coreCompact_locallyPseudoMetrizable x
    exact ⟨V, hv.mem_nhds hx, inferInstance⟩
  have : FirstCountableTopology X := LocallyPseudoMetrizableSpace.firstCountable
  have : CountablePiCharacter X := CountablePiCharacter.of_first
  exact Cardinals.countablePiWeight_of_separable

end TopologyByExample
