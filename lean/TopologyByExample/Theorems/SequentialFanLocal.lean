/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialFanSelection
public import TopologyByExample.Theorems.AlphaNormalLocal
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.IsolatedRefinements

/-!
# Fan tightness on locally Hausdorff and R₁ spaces

Test the Fréchet property on open subspaces and on separable closed
subspaces. Hereditary Lindelöfness suffices on each test subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X]

/-- Fréchet selection is local. -/
theorem frechet_of_charts (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ FrechetUrysohnSpace U) :
    FrechetUrysohnSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨U, ho, hu, hU⟩ := h x
  have h := ho.isOpenEmbedding_subtypeVal
  have hi : (⟨x, hu⟩ : U) ∈ closure (Subtype.val ⁻¹' A : Set U) :=
    h.isOpenMap.preimage_closure_subset_closure_preimage hx
  obtain ⟨u, hv, ht⟩ := hU.closure_subset_seqClosure _ hi
  exact ⟨Subtype.val ∘ u, hv, (continuous_subtypeVal.tendsto _).comp ht⟩

variable [hf : FanTightness .fin X] [SequentialSpace X]

/-- An R₁ space, or a space covered by Hausdorff charts, needs only hereditary
Lindelöfness to apply the closed pseudocharacter argument. -/
theorem frechet_hl [HereditarilyLindelofSpace X] (hs : R1Space X ∨ LocallyHausdorffSpace X) :
    FrechetUrysohnSpace X := by
  rcases hs with _ | h
  · exact frechet_r1
  refine frechet_of_charts fun x ↦ ?_
  obtain ⟨U, hu, _⟩ := h.out x
  have : T2Space (interior U) := (IsEmbedding.inclusion interior_subset).t2Space
  have : FanTightness .fin (interior U) := hf.of_isEmbedding IsEmbedding.subtypeVal
  have := PointExtension.sequential_open (isOpen_interior (s := U)).isOpenEmbedding_subtypeVal
  exact ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hu, frechet_r1⟩

/-- A countable network on a neighbourhood suffices in each of the two cases. -/
theorem frechet_network [h : LocallyCountableNetwork X]
    (hs : R1Space X ∨ LocallyHausdorffSpace X) : FrechetUrysohnSpace X := by
  refine frechet_of_charts fun x ↦ ?_
  obtain ⟨D, hd, _⟩ := h.out x
  have : CountableNetwork (interior D) :=
    CountableNetwork.of_isInducing (IsEmbedding.inclusion interior_subset).isInducing
  have := CountableNetwork.hereditarilyLindelof (X := interior D)
  have : FanTightness .fin (interior D) := hf.of_isEmbedding IsEmbedding.subtypeVal
  have := PointExtension.sequential_open (isOpen_interior (s := D)).isOpenEmbedding_subtypeVal
  refine ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hd, frechet_hl ?_⟩
  rcases hs with _ | _
  · exact .inl inferInstance
  exact .inr (LocallyHausdorffSpace.of_embedding IsEmbedding.subtypeVal)

/-- Transfer from hereditary Lindelöfness on the separable closed subspaces. -/
theorem frechet_hl_separable
    (h : ∀ C : Set X, IsClosed C → SeparableSpace C → HereditarilyLindelofSpace C)
    (hs : R1Space X ∨ LocallyHausdorffSpace X) : FrechetUrysohnSpace X := by
  refine frechet_of_separable fun C hc hsep ↦ ?_
  have := h C hc hsep
  have : FanTightness .fin C := hf.of_isEmbedding IsEmbedding.subtypeVal
  have := PointExtension.sequential_closed hc.isClosedEmbedding_subtypeVal
  apply frechet_hl
  rcases hs with _ | _
  · exact .inl inferInstance
  exact .inr (LocallyHausdorffSpace.of_embedding IsEmbedding.subtypeVal)

/-- Hereditary paracompactness makes each separable closed test space hereditarily
Lindelöf. -/
theorem frechet_paracompact [HereditarilyParacompactSpace X]
    (hs : R1Space X ∨ LocallyHausdorffSpace X) : FrechetUrysohnSpace X := by
  refine frechet_hl_separable (fun C _ _ ↦ ?_) hs
  have : HereditarilyParacompactSpace C :=
    HereditarilyParacompactSpace.of_embedding IsEmbedding.subtypeVal inferInstance
  exact hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact

end TopologyByExample.FanTightness
