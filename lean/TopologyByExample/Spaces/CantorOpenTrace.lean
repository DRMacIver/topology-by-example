/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorTraceSelections
import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Spaces.CantorSetPerfect

/-!
# Cantor space with a countable dense open set

Declaring a countable dense set open gives a topology between the
ordinary Cantor topology and the trace refinement. This space is
H-closed, second countable and meagre in itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CantorOpenTrace

open CantorTraceRefinement (C D)

/-- Binary sequences with a refinement of the ordinary Cantor topology. -/
structure Space where
  /-- The underlying sequence. -/
  val : C

open Space

instance : Nontrivial Space :=
  ⟨⟨fun _ ↦ false⟩, ⟨fun _ ↦ true⟩, fun h ↦ Bool.false_ne_true (congrArg (fun x ↦ x.val 0) h)⟩

instance : TopologicalSpace Space where
  IsOpen W := ∀ x ∈ W, ∃ U : Set C, IsOpen U ∧ x.val ∈ U ∧
    ∀ y : Space, y.val ∈ U → (x.val ∈ D → y.val ∈ D) → y ∈ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hv hw x hx := by
    obtain ⟨A, ha, hxA, hs⟩ := hv x hx.1
    obtain ⟨B, hb, hxB, ht⟩ := hw x hx.2
    exact ⟨A ∩ B, ha.inter hb, ⟨hxA, hxB⟩, fun y hy h ↦ ⟨hs y hy.1 h, ht y hy.2 h⟩⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hx
    obtain ⟨U, ho, hu, hs⟩ := h W hw x hm
    exact ⟨U, ho, hu, fun y hy he ↦ subset_sUnion_of_mem hw (hs y hy he)⟩

private theorem continuous_val : Continuous val :=
  continuous_def.mpr fun U ho _ hx ↦ ⟨U, ho, hx, fun _ hy _ ↦ hy⟩

private theorem val_injective : Function.Injective val :=
  fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h

instance : T2Space Space := T2Space.of_injective_continuous val_injective continuous_val

private theorem open_trace : IsOpen (val ⁻¹' D) :=
  fun _ hx ↦ ⟨univ, isOpen_univ, trivial, fun _ _ h ↦ h hx⟩

instance : SecondCountableTopology Space := by
  let B := countableBasis C
  have hc : B.Countable := countable_countableBasis C
  apply IsTopologicalBasis.secondCountableTopology _
    ((hc.image (preimage val)).union (hc.image fun U ↦ val ⁻¹' (U ∩ D)))
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ (⟨U, hu, rfl⟩ | ⟨U, hu, rfl⟩)
    · exact (isOpen_of_mem_countableBasis hu).preimage continuous_val
    exact ((isOpen_of_mem_countableBasis hu).preimage continuous_val).inter open_trace
  intro x V hx hv
  obtain ⟨U, ho, hm, hs⟩ := hv x hx
  obtain ⟨W, hw, hxm, hwU⟩ := (isBasis_countableBasis C).mem_nhds_iff.mp (ho.mem_nhds hm)
  by_cases hd : x.val ∈ D
  · exact ⟨_, .inr ⟨W, hw, rfl⟩, ⟨hxm, hd⟩, fun y hy ↦ hs y (hwU hy.1) fun _ ↦ hy.2⟩
  exact ⟨_, .inl ⟨W, hw, rfl⟩, hxm, fun y hy ↦ hs y (hwU hy) fun h ↦ (hd h).elim⟩

/-- The ordinary Cantor topology is metrizable. -/
theorem submetrizable : SubmetrizableSpace Space := by
  refine ⟨_, continuous_iff_le_induced.mp continuous_val, ?_⟩
  let : TopologicalSpace Space := induced val inferInstance
  exact (IsEmbedding.induced val_injective).metrizableSpace

private def forget (x : CantorTraceRefinement.Space) : Space := mk x.val

private theorem forget_surjective : Function.Surjective forget :=
  fun x ↦ ⟨⟨x.val⟩, rfl⟩

private theorem continuous_forget : Continuous forget := by
  refine continuous_def.mpr ?_
  intro W ho x hx
  obtain ⟨U, hu, hm, hs⟩ := ho (forget x) hx
  exact ⟨U, hu, hm, fun y hy ↦ hs (forget y) hy.1 fun _ ↦ hy.2⟩

/-- The identity map from the trace refinement is continuous and onto. -/
theorem hClosed : HClosedSpace Space :=
  ⟨inferInstance, CantorTraceRefinement.hClosed.2.image continuous_forget forget_surjective⟩

/-- A sequence from the trace keeps its cluster points under the continuous map. -/
theorem countablyPracompact : CountablyPracompactSpace Space :=
  CantorTraceRefinement.countablyPracompact.dense_image continuous_forget
    forget_surjective.denseRange

private theorem dense_trace (x : Space) : Dense (val ⁻¹' D \ {x}) := by
  apply dense_iff_inter_open.mpr
  rintro W ho ⟨y, hy⟩
  obtain ⟨U, hu, hm, hs⟩ := ho y hy
  have hd : Dense D := denseRange_denseSeq C
  obtain ⟨z, hz, hne⟩ := (dense_compl_singleton x.val).inter_open_nonempty _ hu ⟨_, hm⟩
  obtain ⟨w, ⟨hw, he⟩, hwD⟩ := hd.inter_open_nonempty _ (hu.sdiff isClosed_singleton)
    ⟨z, hz, hne⟩
  exact ⟨mk w, hs _ hw (fun _ ↦ hwD), hwD, fun h ↦ he (congrArg val h)⟩

/-- The trace is countable and crowded, with nowhere dense complement. -/
theorem not_secondCategory : ¬ ¬ IsMeagre (univ : Set Space) := by
  have hd : Dense (val ⁻¹' D) := (dense_trace (mk (denseSeq C 0))).mono sdiff_subset
  have hn : IsNowhereDense (val ⁻¹' D)ᶜ := by
    rw [IsNowhereDense, open_trace.isClosed_compl.closure_eq, interior_eq_empty_iff_dense_compl,
      compl_compl]
    exact hd
  have hm (x : Space) : IsNowhereDense ({x} : Set Space) := by
    rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_eq_empty_iff_dense_compl]
    apply (dense_trace x).mono
    exact fun _ h ↦ h.2
  have hc : (val ⁻¹' D).Countable := (countable_range _).preimage val_injective
  apply not_not.mpr
  refine ((isMeagre_biUnion hc fun x _ ↦ (hm x).isMeagre).union hn.isMeagre).mono ?_
  intro x _
  by_cases h : x ∈ val ⁻¹' D
  · exact .inl (mem_iUnion₂.mpr ⟨x, h, rfl⟩)
  exact .inr h

end TopologyByExample.CantorOpenTrace
