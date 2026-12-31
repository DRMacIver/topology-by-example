/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Theorems.HewittRealcompactification

/-!
# Remote points of separable spaces

Remote points lift through the Stone–Čech map of a dense embedding. Taking the Hewitt
realcompactification reduces the remote point question for separable non-pseudocompact
spaces to the case of separable noncompact realcompact spaces. Similarly, the question
about products with discrete spaces reduces to compact Hausdorff factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RemoteLifts

open PorterWoodsMonkSetTheory

private theorem lift {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} (he : IsEmbedding e) (hd : DenseRange e)
    {p : StoneCech Y} (hp : IsRemotePoint p) : ∃ q : StoneCech X, IsRemotePoint q := by
  have hc : Continuous (stoneCechUnit ∘ e) := continuous_stoneCechUnit.comp he.continuous
  let f := stoneCechExtend hc
  have hf : Continuous f := continuous_stoneCechExtend hc
  have hfe : f ∘ stoneCechUnit = stoneCechUnit ∘ e := stoneCechExtend_extends hc
  have hs : range (stoneCechUnit ∘ e) ⊆ range f := by
    rw [← hfe]
    exact range_comp_subset_range _ _
  have hsur : p ∈ range f :=
    closure_minimal hs (isCompact_range hf).isClosed
      ((denseRange_stoneCechUnit.comp hd continuous_stoneCechUnit) p)
  obtain ⟨q, rfl⟩ := hsur
  refine ⟨q, ?_, ?_⟩
  · rintro ⟨x, rfl⟩
    exact hp.1 ⟨e x, (congrFun hfe x).symm⟩
  · intro D hD hq
    apply hp.2 _ (he.isInducing.isNowhereDense_image hD)
    rw [← image_comp, ← hfe, image_comp]
    exact mem_closure_image hf.continuousAt hq

private theorem noncompact {X : Type} [TopologicalSpace X] (h : ¬ PseudocompactSpace X) :
    ¬ CompactSpace (HewittRealcompactification X) := by
  intro hc
  apply h
  refine ⟨fun f ↦ ?_⟩
  have hs : range f ⊆ range (HewittRealcompactification.extend f) := by
    rintro _ ⟨x, rfl⟩
    exact ⟨HewittRealcompactification.unit x, rfl⟩
  have hb := isCompact_range (HewittRealcompactification.extend f).continuous
  exact ⟨hb.bddAbove.mono hs, hb.bddBelow.mono hs⟩

/-- TBE-OP-1743 and TBE-OP-0387 have the same answer. -/
public theorem equivalent :
    SeparableRealcompactNonCompactHasRemotePoint ↔ SeparableNonPseudocompactHasRemotePoint := by
  constructor
  · intro h X _ _ _ hx
    have hs := HewittRealcompactification.denseRange_unit (X := X)
    obtain ⟨p, hp⟩ := h (HewittRealcompactification X) inferInstance
      (hs.separableSpace HewittRealcompactification.continuous_unit)
      ⟨inferInstance, realcompactSpace_iff_exists_closedEmbedding.mp inferInstance⟩
      (noncompact hx)
    exact lift HewittRealcompactification.isEmbedding_unit hs hp
  · intro h X _ ht hs hr hn
    have : RealcompactSpace X := realcompactSpace_iff_exists_closedEmbedding.mpr hr.2
    exact h X ht hs fun _ ↦ hn RealcompactSpace.compactSpace

/-- TBE-OP-2996 and TBE-OP-0986 have the same answer. -/
public theorem discrete_iff :
    BetaNatAndUltrafilters.EveryCompactAdmitsDiscreteProductWithRemotePoint ↔
    PearlTopologyProceedings1.PearlNewClassicDowEveryTychonoffDiscreteRemote := by
  constructor
  · intro h X _ _ _
    obtain ⟨κ, t, hd, p, hp⟩ := h (StoneCech X) inferInstance
      ⟨stoneCechUnit (Classical.arbitrary X)⟩ inferInstance inferInstance
    exact ⟨κ, t, hd, lift (IsEmbedding.id.prodMap isEmbedding_stoneCechUnit)
      (denseRange_id.prodMap denseRange_stoneCechUnit) hp⟩
  · intro h X _ hne _ _
    exact h X hne inferInstance

end TopologyByExample.OpenProblems.Resolved.RemoteLifts
