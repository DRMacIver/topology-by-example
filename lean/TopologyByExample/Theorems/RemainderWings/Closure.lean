/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RemainderWings.Intersections
public import TopologyByExample.Theorems.LeafBundle033

/-!
# Closures of open sets with no infinite compact subset on the frontier

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RemainderWings

open Set
open Topology TopologicalSpace Filter ClopenPatterns Cardinal

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [SequentiallyDiscreteSpace X] {U : Set X}

theorem interior_closure (hg : InfiniteGdeltaInterior X) (ho : IsOpen U)
    (hb : ∀ K ⊆ frontier U, IsCompact K → K.Finite) :
    InfiniteGdeltaInterior (closure U) := by
  have : CompactSpace (closure U) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have := SequentiallyDiscreteSpace.subtype (X := X) (closure U)
  intro S hs hn
  obtain ⟨K, hk, hi, hc⟩ := infinite_compact (infinite_nhds hg ho) hs hn
  have hG := InfiniteGdeltaInterior.of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal hg
  let f := inclusion (subset_closure : U ⊆ closure U)
  have hf : IsOpenEmbedding f := IsOpenEmbedding.inclusion _ (ho.preimage continuous_subtypeVal)
  apply hG.interior_of_openEmbedding hf hs
  by_contra hh
  have he : Subtype.val '' K ⊆ frontier U := by
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨x.property, fun h ↦ hh ⟨⟨x.val, interior_subset h⟩, ?_⟩⟩
    exact hk hx
  exact hi ((hb _ he (hc.image continuous_subtypeVal)).of_finite_image
    Subtype.val_injective.injOn)

variable [ZeroDimensionalSpace X]

theorem homeomorphic (hch : continuum.{0} = aleph 1) (hS : CountableSeparation X)
    (hg : InfiniteGdeltaInterior X) (hw : WeightAtMost X continuum)
    (ho : IsOpen U) (hn : U.Nonempty) (hb : ∀ K ⊆ frontier U, IsCompact K → K.Finite) :
    Nonempty (closure U ≃ₜ X) := by
  have : Nonempty X := hn.to_type
  have : Nonempty (closure U) := hn.closure.to_subtype
  have : CompactSpace (closure U) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  exact nonempty_homeomorph_of_ch hch (hS.closed isClosed_closure)
    (interior_closure hg ho hb) hS hg
    (WeightAtMost.of_isInducing IsInducing.subtypeVal hw) hw

end TopologyByExample.RemainderWings
