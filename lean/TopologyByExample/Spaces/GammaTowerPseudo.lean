/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerEmbedding

/-!
# Pseudonormality of every subspace

A countable family of old points lies in one countable compact open
initial lift. Its complement contains no nonisolated member of the
first side.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Topology

variable {Y : Type} [TopologicalSpace Y]

/-- Separate in a countable clopen part and use singletons on the
remaining part of the first side. -/
theorem separate_pieces [RegularSpace Y] {F H W : Set Y} (hf : IsClosed F)
    (hh : IsClosed H) (hd : Disjoint F H) (hw : IsClopen W) (hc : W.Countable)
    (ho : IsOpen (F \ W)) : SeparatedNhds F H := by
  have : Countable W := hc.to_subtype
  have : ParacompactSpace W := paracompactSpace_of_regularSpace_of_lindelofSpace
  have : NormalSpace W := normalSpace_of_paracompactSpace_of_regularSpace
  let f : W → Y := Subtype.val
  obtain ⟨U, V, hu, hv, hs, ht, he⟩ := NormalSpace.normal (f ⁻¹' F) (f ⁻¹' H)
    (hf.preimage continuous_subtypeVal) (hh.preimage continuous_subtypeVal)
    (hd.preimage f)
  refine ⟨(f '' U) ∪ (F \ W), (f '' V) ∪ (W ∪ F)ᶜ,
    (hw.isOpen.isOpenMap_subtypeVal _ hu).union ho,
    (hw.isOpen.isOpenMap_subtypeVal _ hv).union (hw.isClosed.union hf).isOpen_compl, ?_, ?_, ?_⟩
  · intro x hx
    by_cases h : x ∈ W
    · exact Or.inl ⟨⟨x, h⟩, hs hx, rfl⟩
    exact Or.inr ⟨hx, h⟩
  · intro x hx
    by_cases h : x ∈ W
    · exact Or.inl ⟨⟨x, h⟩, ht hx, rfl⟩
    exact Or.inr (fun he ↦ disjoint_right.mp hd hx (he.resolve_left h))
  refine disjoint_left.mpr ?_
  rintro _ (⟨x, hx, rfl⟩ | h) (⟨y, hy, hyx⟩ | h')
  · exact disjoint_left.mp he hx (Subtype.val_injective hyx ▸ hy)
  · exact h' (Or.inl x.property)
  · exact h.2 (hyx ▸ y.property)
  exact h' (Or.inr h.1)

variable (C : Chain)

theorem pseudo_embedding {f : Y → C.Space} (hf : IsEmbedding f) :
    PseudonormalSpace Y := by
  have : RegularSpace Y := hf.isInducing.regularSpace
  constructor
  intro F H hc hF hH hd
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable
    ((hc.image f).preimage C.marked.embedding.injective)
  let W := C.block (a, a) 0
  have hw : IsClopen W := ⟨(C.block_compact _ _).isClosed, C.block_open _ _⟩
  have hc' : W.Countable := C.system.patch_countable _ _
  refine separate_pieces hF hH hd (hw.preimage hf.continuous)
    (hc'.preimage hf.injective) ?_
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  rcases C.marked.covers (f y) with ⟨x, hx⟩ | ⟨n, hn⟩
  · have hx' : x ≤ a := ha (show x ∈ C.marked.old ⁻¹' f '' F from ⟨y, hy.1, hx.symm⟩)
    apply (hy.2 _).elim
    rw [mem_preimage, ← hx]
    exact (C.old_mem _ _ _).mpr ((interval_diag a).symm ▸ hx')
  refine mem_of_superset (((C.marked.isolated n).preimage hf.continuous).mem_nhds hn.symm) ?_
  intro z hz
  exact hf.injective ((show f z = C.marked.added n from hz).trans hn) ▸ hy

theorem hereditarily_pseudonormal (A : Set C.Space) : PseudonormalSpace A :=
  C.pseudo_embedding IsEmbedding.subtypeVal

theorem psi_pseudonormal : PseudonormalSpace C.increments.Space :=
  C.pseudo_embedding C.psi_embedding.isEmbedding

end TopologyByExample.GammaTowers.Chain
