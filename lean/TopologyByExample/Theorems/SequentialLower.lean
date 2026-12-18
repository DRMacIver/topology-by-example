/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLower
public import TopologyByExample.Theorems.Compactness

/-!
# Sequentiality of finite lower Vietoris hyperspaces

Projecting a sequentially closed relation along a countable compact set
preserves sequential closedness. Apply this to products and then induct
on the size of a finite set, projecting along one coordinate at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem seqClosed_projection [Countable X] {K : Set X} (hk : IsCompact K)
    {A : Set (X × Y)} (ha : IsSeqClosed A) :
    IsSeqClosed {y : Y | ∃ z : K, (z.val, y) ∈ A} := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : SeqCompactSpace K := seqCompactSpace_of_compactSpace_of_countable
  intro u y hu ht
  choose v hv using hu
  obtain ⟨z, φ, hφ, hz⟩ := SeqCompactSpace.tendsto_subseq v
  exact ⟨z, ha (fun n ↦ hv (φ n))
    ((continuous_subtypeVal.continuousAt.tendsto.comp hz).prodMk_nhds
      (ht.comp hφ.tendsto_atTop))⟩

/-- A countable locally compact sequential left factor preserves sequentiality. -/
theorem sequential_countable_prod_left [Countable X] [LocallyCompactSpace X]
    [SequentialSpace X] [SequentialSpace Y] : SequentialSpace (X × Y) := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)⟩
  rintro ⟨x, y⟩ hx
  have hc : IsClosed {z : X | (z, y) ∈ A} :=
    IsSeqClosed.isClosed fun _ _ hu ht ↦ ha hu (ht.prodMk_nhds tendsto_const_nhds)
  obtain ⟨K, hk, hxk, hd⟩ := exists_compact_subset hc.isOpen_compl (x := x) hx
  have hb := (seqClosed_projection hk ha).isClosed
  have hy : y ∉ {w : Y | ∃ z : K, (z.val, w) ∈ A} := fun ⟨z, hz⟩ ↦ hd z.property hz
  refine mem_of_superset (prod_mem_nhds (mem_interior_iff_mem_nhds.mp hxk)
    (hb.isOpen_compl.mem_nhds hy)) ?_
  exact fun p hp h ↦ hp.2 ⟨⟨p.1, hp.1⟩, h⟩

/-- A countable locally compact sequential right factor preserves sequentiality. -/
theorem sequential_countable_prod_right [SequentialSpace X] [Countable Y]
    [LocallyCompactSpace Y] [SequentialSpace Y] : SequentialSpace (X × Y) :=
  (Homeomorph.sequentialSpace_iff (Homeomorph.prodComm X Y)).2 sequential_countable_prod_left

namespace FiniteLower

private theorem down {A : Set (FiniteLower X)} (ha : IsSeqClosed A)
    {B C : FiniteLower X} (h : B.val ⊆ C.val) (hc : C ∈ A) : B ∈ A :=
  ha (fun _ ↦ hc) (tendsto_const_nhds.mono_right (specLE_iff_specializes.mp (upward h)))

variable [Countable X] [LocallyCompactSpace X] [SequentialSpace X]

private theorem outside (s : Finset X) (hs : s.Nonempty) (A : Set (FiniteLower X))
    (ha : IsSeqClosed A) (hn : (⟨s, hs⟩ : FiniteLower X) ∉ A) :
    Aᶜ ∈ 𝓝 (⟨s, hs⟩ : FiniteLower X) := by
  classical
  induction s using Finset.induction_on generalizing A with
  | empty => simp at hs
  | @insert x s _ ih =>
    by_cases h : s.Nonempty
    · let B : FiniteLower X := ⟨s, h⟩
      let f : X × FiniteLower X → FiniteLower X := fun p ↦ join (one p.1, p.2)
      have hf : Continuous f :=
        cont_join.comp ((cont_one.comp continuous_fst).prodMk continuous_snd)
      have he : f (x, B) = ⟨insert x s, hs⟩ := by ext; simp [f, join, one, B]
      have hc : IsClosed {z : X | f (z, B) ∈ A} :=
        IsSeqClosed.isClosed fun _ _ hu ht ↦
          ha hu (hf.seqContinuous (ht.prodMk_nhds tendsto_const_nhds))
      have hx : f (x, B) ∉ A := he.symm ▸ hn
      obtain ⟨K, hk, hxk, hd⟩ := exists_compact_subset hc.isOpen_compl (x := x) hx
      have hp := seqClosed_projection hk (ha.preimage hf.seqContinuous)
      have hb := ih h _ hp (fun ⟨z, hz⟩ ↦ hd z.property hz)
      have hh : (⟨insert x s, hs⟩ : FiniteLower X) ⤳ B := by
        rw [← he]
        exact specLE_iff_specializes.mp (upward Finset.subset_union_right)
      have hu : (⟨insert x s, hs⟩ : FiniteLower X) ∈ hit (interior K) :=
        ⟨x, Finset.mem_insert_self _ _, hxk⟩
      refine mem_of_superset (inter_mem ((open_hit isOpen_interior).mem_nhds hu) (hh hb)) ?_
      rintro C ⟨⟨y, hy, hyk⟩, hC⟩ hca
      exact hC ⟨⟨y, interior_subset hyk⟩, down ha (by simp [f, join, one, hy]) hca⟩
    · obtain rfl := Finset.not_nonempty_iff_eq_empty.mp h
      have hc := (ha.preimage cont_one.seqContinuous).isClosed
      have hu : (⟨insert x ∅, hs⟩ : FiniteLower X) ∈ hit (one ⁻¹' A)ᶜ :=
        ⟨x, Finset.mem_insert_self _ _, hn⟩
      refine mem_of_superset ((open_hit hc.isOpen_compl).mem_nhds hu) ?_
      rintro B ⟨y, hy, hB⟩ hb
      exact hB (down ha (by simp [one, hy]) hb)

/-- The finite lower hyperspace of a countable locally compact sequential space is sequential. -/
theorem sequential : SequentialSpace (FiniteLower X) := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)⟩
  exact fun ⟨s, hs⟩ hn ↦ outside s hs A ha hn

end FiniteLower

end TopologyByExample
