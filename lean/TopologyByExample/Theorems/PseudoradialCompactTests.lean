/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.CompactSequenceTests

/-!
# Radial closure and compact subspace tests

If a radially closed set meets each compact subspace in a compact set, its
preimage under every map from a compact Hausdorff space is closed. The key
step is to extract a convergent well-ordered net from decreasing compact sets
without any separation hypothesis on the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore

universe u

variable {K : Type u} {X : Type*} [TopologicalSpace K] [TopologicalSpace X] {A : Set X}

private theorem maximal_open {I : Type*} (B : I → Set X) (hc : ∀ i, IsCompact (B i))
    (hn : ∀ i, (B i).Nonempty) :
    ∃ U, Maximal (fun U ↦ IsOpen U ∧ ∀ i, ¬ B i ⊆ U) U := by
  let S := {U : Set X | IsOpen U ∧ ∀ i, ¬ B i ⊆ U}
  obtain ⟨U, -, hu⟩ := zorn_subset_nonempty S (fun c hs hch hne ↦ by
    refine ⟨⋃₀ c, ⟨isOpen_sUnion fun _ h ↦ (hs h).1, fun i hcov ↦ ?_⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
    obtain ⟨V, hv, he⟩ := (hc i).elim_directedOn_cover c (fun _ h ↦ (hs h).1)
      hcov hch.directedOn hne
    exact (hs hv).2 i he) ∅ ⟨isOpen_empty, fun i h ↦ (hn i).ne_empty (subset_empty_iff.mp h)⟩
  exact ⟨U, hu⟩

private theorem inter_chain [CompactSpace K] {f : K → X} (hf : Continuous f)
    (ha : ChainClosed A) (hc : ∀ B, IsCompact B → IsCompact (A ∩ B))
    {I : Type*} [Nonempty I] [LinearOrder I] [WellFoundedLT I]
    (C : I → Set K) (hC : ∀ i, IsClosed (C i)) (hm : Antitone C)
    (hn : ∀ i, ∃ x ∈ C i, f x ∈ A) :
    ∃ z ∈ ⋂ i, C i, f z ∈ A := by
  let B (i : I) := A ∩ f '' C i
  have hB (i) : IsCompact (B i) := hc _ ((hC i).isCompact.image hf)
  have he (i) : (B i).Nonempty := by
    obtain ⟨x, hx, h⟩ := hn i
    exact ⟨f x, h, mem_image_of_mem f hx⟩
  obtain ⟨U, ⟨hu, hs⟩, hmax⟩ := maximal_open B hB he
  choose y hy hy' using fun i ↦ not_subset.mp (hs i)
  let D (i : I) := C i ∩ f ⁻¹' Uᶜ
  have hd : Antitone D := fun _ _ h ↦ inter_subset_inter_left _ (hm h)
  have hne (i) : (D i).Nonempty := by
    obtain ⟨x, hx, heq⟩ := (hy i).2
    exact ⟨x, hx, show f x ∉ U from heq.symm ▸ hy' i⟩
  have hcl (i) : IsClosed (D i) := (hC i).inter (hu.isClosed_compl.preimage hf)
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    D hd.directed_ge hne (fun i ↦ (hcl i).isCompact) hcl
  have hz' (i) := mem_iInter.mp hz i
  refine ⟨z, mem_iInter.mpr fun i ↦ (hz' i).1, ha.mem (f := y) (fun i ↦ (hy i).1) ?_⟩
  apply tendsto_nhds.mpr
  intro V hv hzV
  have hcover : ∃ i, B i ⊆ U ∪ V := by
    by_contra! h
    exact (hz' (Classical.arbitrary I)).2 (hmax ⟨hu.union hv, h⟩
      subset_union_left (Or.inr hzV))
  obtain ⟨i, hi⟩ := hcover
  refine (eventually_ge_atTop i).mono fun j hj ↦ ?_
  exact (hi ⟨(hy j).1, image_mono (hm hj) (hy j).2⟩).resolve_left (hy' j)

private theorem closed_of_inter_chain {F : Set K} [T2Space K]
    (hc : ∀ {I : Type u} [Nonempty I] [LinearOrder I] [WellFoundedLT I]
      (C : I → Set K), (∀ i, IsClosed (C i)) → Antitone C →
      (∀ i, ∃ x ∈ C i, x ∈ F) → ∃ z ∈ ⋂ i, C i, z ∈ F) : IsClosed F := by
  refine isClosed_of_closure_subset fun q hq ↦ ?_
  have hsep (x : K) : ∃ V ∈ 𝓝 q, IsClosed V ∧ (x ∈ V → x = q) := by
    by_cases h : x = q
    · exact ⟨univ, univ_mem, isClosed_univ, fun _ ↦ h⟩
    obtain ⟨U, V, hu, hv, hx, hq', hd⟩ := t2_separation h
    exact ⟨Uᶜ, mem_of_superset (hv.mem_nhds hq') (disjoint_left.mp hd.symm),
      hu.isClosed_compl, fun hn ↦ (hn hx).elim⟩
  choose V hv hcl heq using hsep
  let : LinearOrder K := WellOrderingRel.isWellOrder.linearOrder
  have : WellFoundedLT K := (WellOrderingRel.isWellOrder (α := K)).wf
  let C (i : K) := ⋂ j ≤ i, V j
  have hC (i) : IsClosed (C i) := isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ hcl j
  have hm : Antitone C := fun _ _ h ↦ iInter₂_mono' fun j hj ↦ ⟨j, hj.trans h, Subset.rfl⟩
  have hmeet (i : K) (D : Set K) (hd : D ∈ 𝓝 q) (hdc : IsClosed D) :
      ∃ x ∈ C i ∩ D, x ∈ F := by
    induction i using WellFoundedLT.induction generalizing D with
    | ind i ih =>
      have hprev : ∃ x ∈ ⋂ j : Iio i, C j ∩ (V i ∩ D), x ∈ F ∧ x ∈ V i ∩ D := by
        rcases isEmpty_or_nonempty (Iio i) with h | h
        · obtain ⟨x, hxd, hxf⟩ := mem_closure_iff_nhds.mp hq _ (inter_mem (hv i) hd)
          exact ⟨x, mem_iInter.mpr fun j ↦ isEmptyElim j, hxf, hxd⟩
        obtain ⟨x, hx, hxf⟩ := hc (fun j : Iio i ↦ C j ∩ (V i ∩ D))
          (fun j ↦ (hC j).inter ((hcl i).inter hdc))
          (fun j k hjk ↦ inter_subset_inter_left _ (hm hjk))
          (fun j ↦ ih j j.property _ (inter_mem (hv i) hd) ((hcl i).inter hdc))
        exact ⟨x, hx, hxf, (mem_iInter.mp hx (Classical.arbitrary (Iio i))).2⟩
      obtain ⟨x, hx, hxf, hxv, hxd⟩ := hprev
      refine ⟨x, ⟨mem_iInter₂.mpr fun j hj ↦ ?_, hxd⟩, hxf⟩
      rcases hj.eq_or_lt with rfl | hlt
      · exact hxv
      exact mem_iInter₂.mp (mem_iInter.mp hx ⟨j, hlt⟩).1 j le_rfl
  have : Nonempty K := ⟨q⟩
  obtain ⟨z, hz, hzf⟩ := hc C hC hm fun i ↦ by
    obtain ⟨x, hx, hf⟩ := hmeet i univ univ_mem isClosed_univ
    exact ⟨x, hx.1, hf⟩
  exact heq z (mem_iInter₂.mp (mem_iInter.mp hz z) z le_rfl) ▸ hzf

/-- In a compactly generated space a radially closed set meeting each compact
subspace in a compact set is closed. -/
theorem ChainClosed.isClosed_of_compact_inter [CompactlyGeneratedSpace X] (ha : ChainClosed A)
    (hc : ∀ B, IsCompact B → IsCompact (A ∩ B)) : IsClosed A := by
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ closed_of_inter_chain ?_
  exact fun C hC hm hn ↦ inter_chain hf ha hc C hC hm hn

/-- Compact generation implies pseudoradiality when compactness and sequential
compactness coincide on all subspaces. -/
theorem Pseudo.of_compact_iff_seqCompact [CompactlyGeneratedSpace X]
    (h : ∀ B : Set X, IsCompact B ↔ IsSeqCompact B) : Pseudo X := by
  refine ⟨fun A ha ↦ ha.isClosed_of_compact_inter fun B hb ↦ (h _).mpr ?_⟩
  intro u hu
  obtain ⟨x, hx, φ, hφ, ht⟩ := (h B).mp hb (x := u) fun n ↦ (hu n).2
  exact ⟨x, ⟨ha.mem (fun n ↦ (hu (φ n)).1) ht, hx⟩, φ, hφ, ht⟩

/-- A hereditarily Lindelöf compactly generated space is pseudoradial. -/
theorem Pseudo.of_hereditarilyLindelof [CompactlyGeneratedSpace X]
    [HereditarilyLindelofSpace X] : Pseudo X :=
  of_compact_iff_seqCompact CompactSequenceTests.seq_iff_hl

/-- A hereditarily paracompact compactly generated space is pseudoradial. -/
theorem Pseudo.of_hereditarilyParacompact [CompactlyGeneratedSpace X]
    [HereditarilyParacompactSpace X] : Pseudo X :=
  of_compact_iff_seqCompact CompactSequenceTests.seq_iff_hp

end TopologyByExample.RadialMore
