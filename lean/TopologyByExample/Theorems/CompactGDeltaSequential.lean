/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGDeltaCoherence
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Sequentiality of compactly coherent KC spaces with $G_\delta$ points under CH

Under the continuum hypothesis, every compact subspace of a space with $G_\delta$ points is
sequentially compact. A sequentially closed subset therefore meets every compact subspace in
a sequentially compact (hence countably compact) subset, which is compact by the countably
compact subspace theorem for compact spaces with $G_\delta$ points. In a KC space this
intersection is closed, so compact coherence forces the original subset to be closed.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.CompactGDelta

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Under the continuum hypothesis, every compactly coherent ($k_1$) KC space with
$G_\delta$ points is sequential. -/
theorem sequential_of_ch_kc_gdelta_k1 [KCSpace X] [CompactlyCoherentSpace X]
    (ch : continuum.{0} = aleph 1) (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    SequentialSpace X := by
  refine ⟨fun A hA ↦ (CompactlyCoherentSpace.isClosed_iff A).mpr fun K hK ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have hgk : ∀ x : K, IsGδ ({x} : Set K) := fun x ↦ by
    have he : (Subtype.val : K → X) ⁻¹' {x.val} = {x} := by
      ext y; exact Subtype.val_injective.eq_iff
    rw [← he]
    exact (hg x.val).preimage continuous_subtypeVal
  have : SeqCompactSpace K := seqCompact_ch ch hgk
  have hseqcl : IsSeqClosed ((Subtype.val : K → X) ⁻¹' A) :=
    hA.preimage continuous_subtypeVal.seqContinuous
  have hsc : IsSeqCompact ((Subtype.val : K → X) ⁻¹' A) := fun f hf ↦ by
    obtain ⟨x, _, a, ha, ht⟩ := isSeqCompact_univ (X := K) (fun _ ↦ mem_univ _)
    exact ⟨x, hseqcl (fun n ↦ hf (a n)) ht, a, ha, ht⟩
  have hc : IsCompact ((Subtype.val : K → X) ⁻¹' A) :=
    compact_of_countablyCompact hgk hsc.isCountablyCompact
  have hAK_c : IsCompact (A ∩ K) := by
    simpa only [Subtype.image_preimage_coe, inter_comm] using hc.image continuous_subtypeVal
  have hAK_cl : IsClosed (A ∩ K) := KCSpace.isClosed_of_isCompact (A ∩ K) hAK_c
  simpa only [preimage_inter, Subtype.coe_preimage_self, inter_univ] using
    hAK_cl.preimage (continuous_subtypeVal : Continuous (Subtype.val : K → X))

end TopologyByExample.CompactGDelta
