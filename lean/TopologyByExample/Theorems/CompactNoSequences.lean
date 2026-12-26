/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Compact subspaces with Gδ points

When compact subspaces are Hausdorff and points are Gδ, every compact
subspace is first countable and hence sequentially compact. Thus an infinite
compact subspace produces an injective convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- When every compact subspace is sequentially compact, the absence of
injective convergent sequences forces anticompactness. -/
public theorem anticompact_of_compact_seqCompact_of_no_sequence
    (hc : ∀ K : Set X, IsCompact K → SeqCompactSpace K)
    (hn : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  refine ⟨fun K hk ↦ ?_⟩
  have := hc K hk
  apply finite_coe_iff.mp
  apply CompactHausdorff.finite_of_seqCompact_not_hasNontrivialConvergentSequence
  rintro ⟨⟨f, p, hi, ht⟩⟩
  exact hn ⟨⟨Subtype.val ∘ f, p.val, Subtype.val_injective.comp hi,
    (continuous_subtypeVal.tendsto p).comp ht⟩⟩

/-- In a k₁-Hausdorff space with Gδ points, every infinite compact set
contains an injective convergent sequence. -/
public theorem anticompact_of_k1Hausdorff_of_gdeltaPoints_of_no_sequence
    [CompactTests.KOneHausdorff X] (hp : ∀ x : X, IsGδ ({x} : Set X))
    (hn : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  refine anticompact_of_compact_seqCompact_of_no_sequence (fun K hk ↦ ?_) hn
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : T2Space K := CompactTests.KOneHausdorff.out K hk
  have : FirstCountableTopology K := firstCountable_of_countablyCompact_of_gdeltaPoints
    (gdeltaPoints_of_injective continuous_subtypeVal Subtype.val_injective hp)
  infer_instance

end TopologyByExample
