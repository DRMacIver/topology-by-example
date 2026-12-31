/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMonotone
public import TopologyByExample.Theorems.MonotoneTightness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Further consequences of monotone normality on subspaces

Countable tightness makes the compact closures supplied by ω-boundedness sufficient
to test closed sets, even without separation. In a monotonically normal space,
apply sequential compactness to countably compact subspaces and hereditary
Lindelöfness and countable tightness to neighbourhoods with the countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Countable tightness makes closures of countable sets sufficient to test
closedness. Under ω-boundedness all these test spaces are compact. -/
theorem compactlyCoherent_of_omegaBounded_countablyTight
    {X : Type*} [TopologicalSpace X] [ht : CountablyTightSpace X]
    (hb : ∀ S : Set X, S.Countable → IsCompact (closure S)) : CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨B, hs, hc, hx⟩ := ht.out A x hx
  have hf : IsClosed (closure B ∩ A) := by
    rw [← Subtype.image_preimage_coe]
    exact isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap _ (ha _ (hb B hc))
  exact (closure_minimal (subset_inter subset_closure hs) hf hx).2

namespace AlphaMonotone

variable {X : Type*} [TopologicalSpace X] [MonotonicallyNormalSpace X]

/-- A countably compact subspace is sequentially compact, so an infinite one would contain
an injective sequence converging in the ambient space. -/
theorem finite_of_countablyCompact [SequentiallyDiscreteSpace X] {K : Set X}
    (hk : IsCountablyCompact K) : K.Finite := by
  have : MonotonicallyNormalSpace K := monotoneNormal_of_embedding IsEmbedding.subtypeVal
  have := isCountablyCompact_iff_countablyCompactSpace.mp hk
  have hs : IsSeqCompact K := isSeqCompact_iff_seqCompactSpace.mpr seqCompact
  by_contra hin
  let e := (show K.Infinite from hin).natEmbedding _
  obtain ⟨x, _, g, hg, ht⟩ := hs (x := fun n ↦ (e n).val) (fun n ↦ (e n).property)
  obtain ⟨N, hn⟩ := eventually_atTop.mp
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ x ht)
  exact (hg (Nat.lt_succ_self N)).ne (e.injective (Subtype.ext
    ((hn N le_rfl).trans (hn _ (Nat.le_succ N)).symm)))

/-- Countably compact subsets are finite and hence closed. -/
theorem stronglyKC [SequentiallyDiscreteSpace X] : StronglyKCSpace X := by
  have := MonotoneContraction.t4 X
  exact ⟨fun _ hk ↦ (finite_of_countablyCompact hk).isClosed⟩

/-- In particular, all compact subspaces are finite. -/
theorem anticompact [SequentiallyDiscreteSpace X] : AnticompactSpace X :=
  ⟨fun _ hk ↦ finite_of_countablyCompact hk.isCountablyCompact⟩

variable [hl : LocallyCCCSpace X]

/-- Each neighbourhood satisfying the countable chain condition is Lindelöf. -/
theorem locallyLindelof : LocallyLindelofSpace X := by
  refine hl.mono fun U hu ↦ ?_
  have : MonotonicallyNormalSpace U := monotoneNormal_of_embedding IsEmbedding.subtypeVal
  have := MonotoneContraction.hereditarilyLindelof hu
  exact isLindelof_iff_lindelofSpace.mpr inferInstance

/-- Countable tightness follows by working inside one neighbourhood at the point. -/
theorem countablyTight : CountablyTightSpace X := by
  constructor
  intro S x hx
  obtain ⟨U, hn, hu⟩ := hl.out x
  have : MonotonicallyNormalSpace U := monotoneNormal_of_embedding IsEmbedding.subtypeVal
  let T := (Subtype.val : U → X) ⁻¹' S
  have h : (⟨x, mem_of_mem_nhds hn⟩ : U) ∈ closure T := by
    rw [closure_subtype, show Subtype.val '' T = S ∩ U from
      (Subtype.image_preimage_coe _ _).trans (inter_comm _ _)]
    exact MonotoneContraction.mem_closure_inter hx hn
  obtain ⟨B, hb, hc, hp⟩ := (MonotoneContraction.countablyTight hu).out T _ h
  exact ⟨_, image_subset_iff.mpr hb, hc.image _, closure_subtype.mp hp⟩

end AlphaMonotone

end TopologyByExample
