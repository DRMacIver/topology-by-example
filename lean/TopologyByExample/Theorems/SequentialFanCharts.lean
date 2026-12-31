/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialFanLocal
public import TopologyByExample.Theorems.Subspaces.Refinements
public import TopologyByExample.Theorems.AlphaMonotoneGame
import TopologyByExample.Theorems.ClosurePointBounds
import TopologyByExample.Theorems.QuotientCoverProperties
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.LeafBundle026

/-!
# Closed neighbourhoods on the separable subspaces

Apply the finite selection argument to regular Gδ spaces and to spaces
admitting point-countable refinements or a continuous injection into
a monotonically normal space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X] [hf : FanTightness .fin X] [SequentialSpace X]

/-- An injection into a monotonically normal space suffices even when the
original topology is strictly finer. -/
theorem frechet_monotone_injection {Y : Type*} [TopologicalSpace Y] [MonotonicallyNormalSpace Y]
    {f : X → Y} (h : Continuous f) (hi : Function.Injective f) : FrechetUrysohnSpace X := by
  refine frechet_of_separable fun C hc _ ↦ ?_
  have := PointExtension.sequential_closed hc.isClosedEmbedding_subtypeVal
  have : FanTightness .fin C := hf.of_isEmbedding IsEmbedding.subtypeVal
  exact frechet_of_closedPseudo (AlphaMonotone.closedPseudo (h.comp continuous_subtypeVal)
    (hi.comp Subtype.val_injective))

/-- Specialize the injection to the identity. -/
theorem frechet_monotone [MonotonicallyNormalSpace X] : FrechetUrysohnSpace X :=
  frechet_monotone_injection continuous_id Function.injective_id

open KolmogorovQuotient

/-- In the regular case, isolate the fibres of the Kolmogorov quotient. -/
theorem frechet_regular [RegularSpace X] [GDeltaSpace X] : FrechetUrysohnSpace X := by
  have := regularSpace_iff.mpr (inferInstance : RegularSpace X)
  have := gDeltaSpace_iff.mpr (inferInstance : GDeltaSpace X)
  exact frechet_of_quotient (CountableClosedPseudocharacter.of_regular fun _ ↦
    GDeltaSpace.out isClosed_singleton)

variable [MetaLindelofSpace X]

omit [FanTightness .fin X] [SequentialSpace X] in
private theorem lindelof (C : Set X) (hc : IsClosed C) [SeparableSpace C] :
    LindelofSpace C := by
  have := Subspaces.metaLindelof hc.isClosedEmbedding_subtypeVal inferInstance
  exact Refinements.lindelof_of_meta_separable

/-- Separable closed subspaces are Lindelöf, so Gδ points suffice. -/
theorem frechet_meta [T2Space X] (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    FrechetUrysohnSpace X := by
  refine frechet_of_separable fun C hc _ ↦ ?_
  have := PointExtension.sequential_closed hc.isClosedEmbedding_subtypeVal
  have := lindelof C hc
  have : FanTightness .fin C := hf.of_isEmbedding IsEmbedding.subtypeVal
  refine frechet_of_closedPseudo (CountableClosedPseudocharacter.of_lindelof fun x ↦ ?_)
  rw [← Subtype.val_injective.preimage_image (s := {x}), image_singleton]
  exact (hg _).preimage continuous_subtypeVal

/-- In Gδ spaces the closed test spaces are even hereditarily Lindelöf. -/
theorem frechet_meta_gdelta [GDeltaSpace X]
    (hs : R1Space X ∨ LocallyHausdorffSpace X) : FrechetUrysohnSpace X := by
  refine frechet_hl_separable (fun C hc _ ↦ ?_) hs
  have := lindelof C hc
  have : GDeltaSpace C := GDeltaSpace.of_isInducing IsInducing.subtypeVal
  exact GDeltaSpace.hereditarilyLindelof

end TopologyByExample.FanTightness
