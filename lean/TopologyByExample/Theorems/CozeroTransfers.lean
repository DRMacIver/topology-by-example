/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Cozero complements in sums and products

An open summand inherits complements by restriction. For a product with a
separable factor, project a complement along that factor by taking countably
many sections through a dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CozeroComplementedSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem left [CozeroComplementedSpace (X ⊕ Y)] : CozeroComplementedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨f, hf, he⟩ := hu
  let g : X ⊕ Y → ℝ := Sum.elim f (fun _ ↦ 0)
  have cg : Continuous g := hf.sumElim continuous_const
  let W := {z | g z ≠ 0}
  have hw : IsCozero W := ⟨g, cg, by ext; simp [W]⟩
  have hwu : Sum.inl ⁻¹' W = U := by
    ext x
    have hx : f x = 0 ↔ x ∉ U := Set.ext_iff.mp he x
    exact (not_congr hx).trans not_not
  obtain ⟨V, hv, hd, hc⟩ := out _ hw
  refine ⟨_, hv.preimage continuous_inl, ?_, ?_⟩
  · rw [← hwu]
    exact hd.preimage _
  · rw [← hwu, ← preimage_union]
    exact fun x ↦ isOpenMap_inl.preimage_closure_subset_closure_preimage (hc (.inl x))

private theorem join {U : Set X} {V : Set Y} (hu : IsCozero U) (hv : IsCozero V) :
    IsCozero {p : X ⊕ Y | Sum.elim (· ∈ U) (· ∈ V) p} := by
  obtain ⟨f, hf, he⟩ := hu
  obtain ⟨g, hg, he'⟩ := hv
  refine ⟨Sum.elim f g, hf.sumElim hg, ?_⟩
  ext (x | y)
  · exact Set.ext_iff.mp he x
  · exact Set.ext_iff.mp he' y

/-- Cozero complements can be chosen separately on each summand. -/
theorem sum_iff :
    CozeroComplementedSpace (X ⊕ Y) ↔ CozeroComplementedSpace X ∧ CozeroComplementedSpace Y := by
  constructor
  · intro h
    have := (Homeomorph.cozeroComplementedSpace_iff (_root_.Homeomorph.sumComm X Y)).mp h
    exact ⟨left (Y := Y), left (Y := X)⟩
  · rintro ⟨hl, hr⟩
    refine ⟨fun U hu ↦ ?_⟩
    obtain ⟨A, ha, da, ca⟩ := hl.out _ (hu.preimage continuous_inl)
    obtain ⟨B, hb, db, cb⟩ := hr.out _ (hu.preimage continuous_inr)
    refine ⟨_, join ha hb, ?_, ?_⟩
    · apply disjoint_left.mpr
      rintro (x | y)
      · exact fun h k ↦ disjoint_left.mp da h k
      · exact fun h k ↦ disjoint_left.mp db h k
    · rintro (x | y)
      · exact continuous_inl.closure_preimage_subset _ (ca x)
      · exact continuous_inr.closure_preimage_subset _ (cb y)

/-- Project a cozero set along a nonempty separable factor by taking countably many sections. -/
theorem projection [Nonempty Y] [SeparableSpace Y] {V : Set (X × Y)} (hv : IsCozero V) :
    IsCozero (Prod.fst '' V) := by
  let F : ℕ → Set X := fun n ↦ (fun x ↦ (x, denseSeq Y n)) ⁻¹' V
  have he : Prod.fst '' V = ⋃₀ range F := by
    ext x
    constructor
    · rintro ⟨⟨x, y⟩, hp, rfl⟩
      obtain ⟨n, hn⟩ := (denseRange_denseSeq Y).exists_mem_open
        (hv.isOpen.preimage (continuous_const.prodMk continuous_id)) ⟨y, hp⟩
      exact mem_sUnion.mpr ⟨_, mem_range_self n, hn⟩
    · rintro ⟨_, ⟨n, rfl⟩, hn⟩
      exact ⟨(_, denseSeq Y n), hn, rfl⟩
  rw [he]
  refine isCozero_sUnion (countable_range F) ?_
  rintro _ ⟨n, rfl⟩
  exact hv.preimage (continuous_id.prodMk continuous_const)

/-- A cozero complement on the product projects to one on the first factor. -/
theorem fst [Nonempty Y] [SeparableSpace Y] (h : CozeroComplementedSpace (X × Y)) :
    CozeroComplementedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (hu.preimage continuous_fst)
  refine ⟨_, projection hv, ?_, dense_iff_inter_open.mpr ?_⟩
  · apply disjoint_left.mpr
    rintro _ hx ⟨p, hp, rfl⟩
    exact disjoint_left.mp hd hx hp
  · rintro W hw ⟨x, hx⟩
    obtain ⟨y⟩ := ‹Nonempty Y›
    obtain ⟨p, hp, h'⟩ := hc.inter_open_nonempty _ (hw.preimage continuous_fst) ⟨(x, y), hx⟩
    exact ⟨p.1, hp, h'.imp_right fun hv ↦ ⟨p, hv, rfl⟩⟩

/-- The same argument applies to the second projection. -/
theorem snd [Nonempty X] [SeparableSpace X] (h : CozeroComplementedSpace (X × Y)) :
    CozeroComplementedSpace Y :=
  fst ((Homeomorph.cozeroComplementedSpace_iff (_root_.Homeomorph.prodComm X Y)).mp h)

end TopologyByExample.CozeroComplementedSpace
