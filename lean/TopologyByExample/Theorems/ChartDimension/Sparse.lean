/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Local
public import TopologyByExample.Theorems.ChartDimension.Levels
import all TopologyByExample.Theorems.PolishSpacesCore

/-!
# Neighbourhoods and partitions with countable projections

The full inverse image of a countable closed set has an open
neighbourhood still having countable trace. Away from a countable
closed set in the base, two disjoint traces can be separated except
at countably many abscissae.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

open TopologicalSpace PolishSpaces

variable {X J : Type*} [TopologicalSpace X] [TopologicalSpace J] {p : X → J} {q : X → ℝ}

/-- An open neighbourhood of a countable union of fibres can be
taken to have countable trace, provided that union is closed. -/
theorem CountableTraces.neighbourhood [NormalSpace X] (h : CountableTraces p)
    (hp : Continuous p) (hs : Surjective p) (hl : LocallyCountable p) (hq : Coordinate p q)
    {T : Set J} (hc : IsClosed T) (ht : T.Countable) :
    ∃ V : Set X, IsOpen V ∧ p ⁻¹' T ⊆ V ∧ (closure (p '' V)).Countable := by
  let S := p ⁻¹' T
  have hL : IsLindelof S := by
    apply isLindelof_iff_lindelofSpace.mpr
    refine coordinate_lindelof (hq.restrict S) (ht.mono ?_)
    rintro _ ⟨x, rfl⟩
    exact x.property
  choose U hu hu' using hl
  obtain ⟨A, ha, hA⟩ := hL.elim_countable_subcover (fun x ↦ interior (U x))
    (fun _ ↦ isOpen_interior) (fun x _ ↦ mem_iUnion.mpr
      ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩)
  let W := ⋃ x ∈ A, interior (U x)
  have hw : IsOpen W := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_interior
  have hw' : (p '' W).Countable := by
    refine (ha.biUnion (t := fun x _ ↦ p '' U x) fun x _ ↦ hu' x).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨y, hy, x, interior_subset he, rfl⟩
  obtain ⟨V, ho, hv, hv'⟩ := normal_exists_closure_subset (hc.preimage hp) hw hA
  have hh := h (isClosed_closure (s := V)) hw.isClosed_compl
    (disjoint_compl_right.mono_left hv')
  refine ⟨V, ho, hv, (hw'.union hh).mono fun a h' ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs a
  by_cases hx : x ∈ W
  · exact Or.inl (mem_image_of_mem p hx)
  exact Or.inr ⟨closure_mono (image_mono subset_closure) h',
    subset_closure (mem_image_of_mem p hx)⟩

/-- Disjoint closed subsets of a subspace of the line can be
separated by open sets covering all but countably many points. -/
theorem countable_partition {i : J → ℝ} (hi : IsEmbedding i)
    {F G : Set J} (hf : IsClosed F) (hg : IsClosed G) (hd : Disjoint F G) :
    ∃ L R : Set J, IsOpen L ∧ IsOpen R ∧ Disjoint L R ∧ F ⊆ L ∧ G ⊆ R ∧
      ((L ∪ R)ᶜ).Countable := by
  have := hi.secondCountableTopology
  have := hi.metrizableSpace
  obtain ⟨D, hc, hh⟩ := exists_countable_dense ℝ
  let Y := (i ⁻¹' D)ᶜ
  have hy : ZeroDimensionalSpace Y :=
    zeroDimensional_of_embedding_real_dense_compl (hi.comp IsEmbedding.subtypeVal)
      (hh.mono (by rintro _ hx ⟨x, rfl⟩; exact x.property hx))
  obtain ⟨P, ⟨-, L, R, hl, hr, hd', hf', hg', he⟩, hs⟩ :=
    exists_partitionBetween_disjoint_of_zeroDimensional hy hf hg hd
  refine ⟨L, R, hl, hr, hd', hf', hg', ?_⟩
  rw [he, compl_compl]
  exact (hc.preimage hi.injective).mono fun _ hx ↦ by_contra fun hn ↦ disjoint_left.mp hs hx hn

/-- Work in the open complement of the countable set of conflicting
traces and lift the resulting open sets to the original base. -/
theorem separate_except {i : J → ℝ} (hi : IsEmbedding i)
    {F G : Set J} (hf : IsClosed F) (hg : IsClosed G) (hd : (F ∩ G).Countable) :
    ∃ L R : Set J, IsOpen L ∧ IsOpen R ∧ Disjoint L R ∧ Disjoint F R ∧ Disjoint G L ∧
      ((L ∪ R)ᶜ).Countable := by
  let S := (F ∩ G)ᶜ
  have ho : IsOpen S := (hf.inter hg).isOpen_compl
  have hs (x : S) : x.val ∉ F ∩ G := x.property
  obtain ⟨L, R, hl, hr, he, hL, hR, hc⟩ := countable_partition
    (hi.comp IsEmbedding.subtypeVal) (hf.preimage continuous_subtypeVal)
    (hg.preimage continuous_subtypeVal) (disjoint_left.mpr fun x hx hy ↦ hs x ⟨hx, hy⟩)
  refine ⟨Subtype.val '' L, Subtype.val '' R, ho.isOpenMap_subtypeVal _ hl,
    ho.isOpenMap_subtypeVal _ hr, disjoint_image_of_injective Subtype.val_injective he,
    disjoint_image_right.mpr (he.mono_left hL), disjoint_image_right.mpr (he.symm.mono_left hR),
    (hd.union (hc.image Subtype.val)).mono fun x hx ↦ ?_⟩
  by_cases hy : x ∈ F ∩ G
  · exact Or.inl hy
  refine Or.inr ⟨⟨x, hy⟩, fun h ↦ hx ?_, rfl⟩
  rw [← image_union]
  exact mem_image_of_mem Subtype.val h

end TopologyByExample.ChartDimension
