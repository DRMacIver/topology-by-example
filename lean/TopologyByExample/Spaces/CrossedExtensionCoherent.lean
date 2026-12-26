/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossedExtension
public import Mathlib.Topology.Spectral.Prespectral

/-!
# Coherence of the crossed extension

Cover the intersection of two compact saturated sets along the original space first.
Well-filteredness gives compact open neighbourhoods of the two traces whose intersection
is already covered. This leaves only finitely many common roots uncovered, so we can
finish in the columns.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a coherent well-filtered space with a compact open basis, a neighbourhood of
the intersection of two compact saturated sets contains the intersection of compact
open neighbourhoods. -/
theorem exists_compact_open_inter_subset [PrespectralSpace X] [CoherentSpace X]
    [WellFilteredSpace X] {K L U : Set X} (hK : IsCompact K) (sK : IsSaturated K)
    (hL : IsCompact L) (sL : IsSaturated L) (hU : IsOpen U) (h : K ∩ L ⊆ U) :
    ∃ V W : Set X, IsCompact V ∧ IsOpen V ∧ K ⊆ V ∧ IsCompact W ∧ IsOpen W ∧ L ⊆ W ∧
      V ∩ W ⊆ U := by
  let B (A V : Set X) := IsCompact V ∧ IsOpen V ∧ A ⊆ V
  let F := {S : Set X | ∃ V W, B K V ∧ B L W ∧ S = V ∩ W}
  have aux {A V W : Set X} (hv : B A V) (hw : B A W) : B A (V ∩ W) :=
    ⟨CoherentSpace.isCompact_inter _ _ hv.1 (IsOpen.isSaturated hv.2.1)
      hw.1 (IsOpen.isSaturated hw.2.1),
      hv.2.1.inter hw.2.1, subset_inter hv.2.2 hw.2.2⟩
  obtain ⟨P, hp, hp', hp'', _⟩ :=
    PrespectralSpace.exists_isCompact_and_isOpen_between hK isOpen_univ (subset_univ K)
  obtain ⟨Q, hq, hq', hq'', _⟩ :=
    PrespectralSpace.exists_isCompact_and_isOpen_between hL isOpen_univ (subset_univ L)
  have hP : B K P := ⟨hp, hp', hp''⟩
  have hQ : B L Q := ⟨hq, hq', hq''⟩
  have hn : F.Nonempty := ⟨P ∩ Q, P, Q, hP, hQ, rfl⟩
  have hd : DirectedOn (· ⊇ ·) F := by
    rintro _ ⟨V, W, hv, hw, rfl⟩ _ ⟨V', W', hv', hw', rfl⟩
    refine ⟨_, ⟨_, _, aux hv hv', aux hw hw', rfl⟩, ?_, ?_⟩
    · exact fun _ hx ↦ ⟨hx.1.1, hx.2.1⟩
    · exact fun _ hx ↦ ⟨hx.1.2, hx.2.2⟩
  have hc : ∀ S ∈ F, IsCompact S ∧ IsSaturated S := by
    rintro _ ⟨V, W, hv, hw, rfl⟩
    exact ⟨CoherentSpace.isCompact_inter _ _ hv.1 (IsOpen.isSaturated hv.2.1)
        hw.1 (IsOpen.isSaturated hw.2.1),
      IsOpen.isSaturated (hv.2.1.inter hw.2.1)⟩
  have hs : ⋂₀ F ⊆ U := by
    intro x hx
    refine h ⟨?_, ?_⟩
    · rw [← sK]
      intro V hv
      obtain ⟨W, hw, hw', hw'', hwv⟩ :=
        PrespectralSpace.exists_isCompact_and_isOpen_between hK hv.1 hv.2
      exact hwv (mem_sInter.mp hx (W ∩ Q) ⟨W, Q, ⟨hw, hw', hw''⟩, hQ, rfl⟩).1
    · rw [← sL]
      intro V hv
      obtain ⟨W, hw, hw', hw'', hwv⟩ :=
        PrespectralSpace.exists_isCompact_and_isOpen_between hL hv.1 hv.2
      exact hwv (mem_sInter.mp hx (P ∩ W) ⟨P, W, hP, ⟨hw, hw', hw''⟩, rfl⟩).2
  obtain ⟨_, ⟨V, W, hv, hw, rfl⟩, hsub⟩ :=
    WellFilteredSpace.exists_subset_of_sInter_subset _ hn hd hc _ hU hs
  exact ⟨V, W, hv.1, hv.2.1, hv.2.2, hw.1, hw.2.1, hw.2.2, hsub⟩

namespace CrossedExtension

open CrossedColumns

private theorem compact_trace {K V : Set (CrossedExtension X)}
    (hK : IsCompact K) (hV : IsOpen V) (h : base ⁻¹' K ⊆ base ⁻¹' V) :
    IsCompact (col ⁻¹' (K \ V)) := by
  refine (columns.isInducing.isCompact_preimage_iff ?_).mpr (hK.diff hV)
  rintro (x | z) hx
  · exact (hx.2 (h (show x ∈ base ⁻¹' K from hx.1))).elim
  · exact mem_range_self _

private theorem off_anchors {K : Set (CrossedExtension X)} (hK : IsCompact K) :
    CompactOffAnchors (col ⁻¹' K) := by
  intro V ho ha
  let W : Set (CrossedExtension X) := {p | ∀ z, p = col z → z ∈ V}
  have hw : col ⁻¹' W = V := by ext z; simp [W]
  have hu : base ⁻¹' W = (univ : Set X) := by ext x; simp [W]
  have hW : IsOpen W := by
    refine ⟨hu.symm ▸ isOpen_univ, hw.symm ▸ ho, fun x _ ↦ ?_⟩
    exact show anchor x ∈ col ⁻¹' W from hw.symm ▸ ha (mem_range_self _)
  have hh : base ⁻¹' K ⊆ base ⁻¹' W := hu.symm ▸ subset_univ _
  rw [← hw]
  exact compact_trace hK hW hh

private theorem trace_upper {K : Set (CrossedExtension X)} (hK : IsSaturated K) :
    IsUpperSet (col ⁻¹' K) :=
  fun _ _ h hx ↦ isSaturated_iff_forall_specLE.mp hK _ hx _
    ((spec_iff.mpr h).map columns.continuous)

private theorem trace_saturated {K : Set (CrossedExtension X)} (hK : IsSaturated K) :
    IsSaturated (base ⁻¹' K) :=
  isSaturated_iff_forall_specLE.mpr fun _ hx _ hxy ↦ isSaturated_iff_forall_specLE.mp hK
    _ hx _ (hxy.map original.continuous)

private theorem compact_remainder [PrespectralSpace X] [CoherentSpace X] [WellFilteredSpace X]
    {K L U : Set (CrossedExtension X)} (hk : IsCompact K) (sk : IsSaturated K)
    (hl : IsCompact L) (sl : IsSaturated L) (hu : IsOpen U)
    (h : base ⁻¹' (K ∩ L) ⊆ base ⁻¹' U) : IsCompact (col ⁻¹' ((K ∩ L) \ U)) := by
  obtain ⟨V, W, _, hv, hkv, _, hw, hlw, hsub⟩ := exists_compact_open_inter_subset
    (original.isInducing.isCompact_preimage original.isClosed_range hk) (trace_saturated sk)
    (original.isInducing.isCompact_preimage original.isClosed_range hl) (trace_saturated sl)
    hu.1 h
  refine isCompact_inter_off (off_anchors hk) (off_anchors hl) (trace_upper sk)
    (trace_upper sl) hu.2.1 ?_
  have hf := finite_anchors (compact_trace hk (open_expand hv) hkv)
  have hg := finite_anchors (compact_trace hl (open_expand hw) hlw)
  apply (hf.union hg).subset
  rintro _ ⟨⟨⟨hx, hy⟩, hn⟩, x, rfl⟩
  by_cases hp : x ∈ V
  · have hq : x ∉ W := fun h' ↦ hn (hu.2.2 x (hsub ⟨hp, h'⟩))
    exact Or.inr ⟨⟨hy, mt anchor_mem_expand.mp hq⟩, mem_range_self _⟩
  exact Or.inl ⟨⟨hx, mt anchor_mem_expand.mp hp⟩, mem_range_self _⟩

/-- Coherence is preserved on well-filtered spaces with a compact open basis. -/
theorem coherent [PrespectralSpace X] [CoherentSpace X] [WellFilteredSpace X] :
    CoherentSpace (CrossedExtension X) where
  isCompact_inter K L hk sk hl sl := by
    classical
    apply isCompact_of_finite_subcover
    intro ι U ho hc
    have hb : IsCompact (base ⁻¹' (K ∩ L)) :=
      CoherentSpace.isCompact_inter _ _
        (original.isInducing.isCompact_preimage original.isClosed_range hk) (trace_saturated sk)
        (original.isInducing.isCompact_preimage original.isClosed_range hl) (trace_saturated sl)
    obtain ⟨s, hs⟩ := hb.elim_finite_subcover (fun i ↦ base ⁻¹' U i) (fun i ↦ (ho i).1)
      (by rw [← preimage_iUnion]; exact preimage_mono hc)
    let V := ⋃ i ∈ s, U i
    have hv : IsOpen V := isOpen_biUnion fun i _ ↦ ho i
    have hsub : base ⁻¹' (K ∩ L) ⊆ base ⁻¹' V := by
      intro x hx
      obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp (hs hx)
      exact mem_iUnion₂.mpr ⟨i, hi, hx'⟩
    have hr := compact_remainder hk sk hl sl hv hsub
    obtain ⟨t, ht⟩ := hr.elim_finite_subcover (fun i ↦ col ⁻¹' U i) (fun i ↦ (ho i).2.1)
      (by rw [← preimage_iUnion]; exact preimage_mono (sdiff_subset.trans hc))
    refine ⟨s ∪ t, fun y hy ↦ ?_⟩
    by_cases h : y ∈ V
    · obtain ⟨i, hi, hy'⟩ := mem_iUnion₂.mp h
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hy'⟩
    cases y with
    | base x => exact (h (hsub (show x ∈ base ⁻¹' (K ∩ L) from hy))).elim
    | col z =>
      obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (ht (a := z) ⟨hy, h⟩)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hz⟩

end CrossedExtension

end TopologyByExample
