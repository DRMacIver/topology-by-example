/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTestSpecialisations
public import TopologyByExample.Theorems.CompactTestDispersion
public import TopologyByExample.Theorems.CompactSequenceTests
public import TopologyByExample.Theorems.IrreducibleCompactTests
import all TopologyByExample.Theorems.CompactSequenceTests
import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.SeparableHereditarilyParacompact
import Mathlib.Tactic.TypeStar

/-!
# Compact tests under hereditary paracompactness

Closures of countable sets are hereditarily Lindelöf. Apply this to
subsequences to test sequential closedness, or to witnesses to
countable tightness for compact coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactRadialLayers

open CompactSequenceTests

variable {X : Type*} [TopologicalSpace X] [HereditarilyParacompactSpace X]

private theorem hl_closure {S : Set X} (hS : S.Countable) :
    HereditarilyLindelofSpace (closure S) := by
  have := hS.to_subtype
  have : SeparableSpace (closure S) :=
    SeparableSpace.of_denseRange (inclusion (subset_closure : S ⊆ closure S))
      ((denseRange_inclusion_iff _).mpr Subset.rfl)
  have := hp_subtype (closure S)
  exact hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact

/-- The two compactness tests for sequentially closed sets also follow
from hereditary paracompactness. -/
theorem stable_hp {A : Set X} (ha : IsSeqClosed A) : Stable A := by
  refine ⟨ha, ?_, fun u hu ↦ ?_⟩
  · intro C hc
    refine (seq_iff_hp _).mpr fun v hv ↦ ?_
    obtain ⟨x, hx, φ, hφ, ht⟩ := (seq_iff_hp C).mp hc (x := v) fun n ↦ (hv n).2
    exact ⟨x, ⟨ha (fun n ↦ (hv (φ n)).1) ht, hx⟩, φ, hφ, ht⟩
  let S := closure (range u)
  let v (n) : S := ⟨u n, subset_closure (mem_range_self _)⟩
  have : HereditarilyLindelofSpace S := hl_closure (countable_range u)
  obtain ⟨φ, hφ, ht⟩ := SequenceLimits.converges_at_clusters v
  refine ⟨φ, hφ, fun x hx ↦ ?_⟩
  have hxs : x ∈ S := isClosed_closure.mem_of_mapClusterPt hx
    (Eventually.of_forall fun n ↦ (v (φ n)).property)
  have hcl : MapClusterPt (⟨x, hxs⟩ : S) atTop (v ∘ φ) := by
    apply IsInducing.subtypeVal.mapClusterPt_iff.mp
    rwa [← mapClusterPt_comp]
  exact ha (fun n ↦ hu (φ n)) (continuous_subtypeVal.continuousAt.tendsto.comp (ht _ hcl))

section

variable [CompactlyGeneratedSpace X]

/-- Countable dimension suffices to detect closedness by sequences. -/
theorem sequential_hp_dimensional [CountableDimensionalSpace X] : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_countableDimensional (stable_hp ha)⟩

/-- A countable dispersion set suffices as well. -/
theorem sequential_hp_dispersion [HasCountableDispersionSet X] : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_dispersion (stable_hp ha)⟩

/-- Well-filtered spaces with locally closed points. -/
theorem sequential_hp_td [WellFilteredSpace X] [TDSpace X] : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_wellFiltered_td (stable_hp ha)⟩

/-- Well-filtered spaces with symmetric specialisation. -/
theorem sequential_hp_r0 [WellFilteredSpace X] [R0Space X] : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_wellFiltered_r0 ha (stable_hp ha).compact⟩

end

/-- Compact coherence can be tested on separable closed subspaces by
countable tightness. In the pseudoradial case, fan tightness gives the
required local result. -/
theorem compactlyCoherent_hp [RadialMore.Pseudo X] (hf : FanTightness .fin X) :
    CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A hA ↦ isClosed_of_closure_subset fun x hx ↦ ?_
  have := hf.countablyTight
  obtain ⟨S, hs, hc, hxS⟩ := CountablyTightSpace.out A x hx
  let K := closure S
  have hK : IsClosed K := isClosed_closure
  have : HereditarilyLindelofSpace K := hl_closure hc
  have : ParacompactSpace K := HereditarilyParacompactSpace.out K
  have : RadialMore.Pseudo K := RadialMore.Pseudo.of_closedEmbedding hK.isClosedEmbedding_subtypeVal
  have : CompactlyCoherentSpace K :=
    FanTightness.compact_test_para (FanTightness.of_isEmbedding IsEmbedding.subtypeVal hf)
  have hrel : IsClosed (Subtype.val ⁻¹' A : Set K) := by
    refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun C hC ↦ ?_
    let e : C → (Subtype.val '' C : Set X) := fun z ↦ ⟨z.val.val, mem_image_of_mem _ z.property⟩
    have he : Continuous e :=
      (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
    exact (hA _ (hC.image continuous_subtypeVal)).preimage he
  have hclosed := hK.isClosedEmbedding_subtypeVal.isClosedMap _ hrel
  rw [image_preimage_eq_inter_range, Subtype.range_coe] at hclosed
  exact (closure_minimal (subset_inter hs subset_closure) hclosed hxS).1

end TopologyByExample.CompactRadialLayers
