/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Pieces
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Pseudocompactness and cozero complementation depend only on the base

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

theorem pseudocompact_iff : PseudocompactSpace (Space A S T) ↔ PseudocompactSpace A.B := by
  constructor
  · intro _
    exact PseudocompactSpace.of_surjective (continuous_foot (A := A) (S := S) (T := T))
      fun b ↦ ⟨base b, rfl⟩
  · intro _
    refine ⟨fun f ↦ ?_⟩
    let g : C(A.B, ℝ) := ⟨f ∘ base, f.continuous.comp continuous_base⟩
    have he : range f = range g := by
      ext y
      exact ⟨by rintro ⟨x, rfl⟩; exact ⟨foot x, ((foot_specializes x).map f.continuous).eq⟩,
        by rintro ⟨x, rfl⟩; exact ⟨base x, rfl⟩⟩
    rw [he]
    exact PseudocompactSpace.bddAbove_and_bddBelow_range g

theorem dense_of_trace {U : Set (Space A S T)} (h : Dense (base ⁻¹' U)) : Dense U := by
  apply dense_iff_inter_open.mpr
  rintro V hv ⟨x, hx⟩
  obtain ⟨b, hb, hb'⟩ := dense_iff_inter_open.mp h _ (open_iff.mp hv).trace
    ⟨foot x, (open_iff.mp hv).site x hx⟩
  exact ⟨base b, hb, hb'⟩

theorem dense_trace {U : Set (Space A S T)} (h : Dense U) (ho : IsOpen U) :
    Dense (base ⁻¹' U) := by
  apply dense_iff_inter_open.mpr
  rintro V hv ⟨x, hx⟩
  obtain ⟨y, hy, hy'⟩ := dense_iff_inter_open.mp h _ (hv.preimage continuous_foot)
    ⟨base x, hx⟩
  exact ⟨foot y, hy, (open_iff.mp ho).site y hy'⟩

theorem cozero_site {U : Set (Space A S T)} (h : IsCozero U) (x : Space A S T) :
    base (foot x) ∈ U ↔ x ∈ U := by
  obtain ⟨f, hf, he⟩ := h
  suffices base (foot x) ∈ Uᶜ ↔ x ∈ Uᶜ by exact not_iff_not.mp this
  rw [← he, mem_preimage, mem_preimage, ((foot_specializes x).map hf).eq]

theorem cozero_iff :
    CozeroComplementedSpace (Space A S T) ↔ CozeroComplementedSpace A.B := by
  constructor
  · intro _
    refine ⟨fun U hu ↦ ?_⟩
    have hu' := hu.preimage (continuous_foot (S := S) (T := T))
    obtain ⟨V, hv, hd, h⟩ := CozeroComplementedSpace.out _ hu'
    exact ⟨base ⁻¹' V, hv.preimage continuous_base,
      disjoint_left.mpr fun {b} hb hb' ↦ disjoint_left.mp hd (show base b ∈ foot ⁻¹' U from hb) hb',
      dense_trace h (hu'.isOpen.union hv.isOpen)⟩
  · intro _
    refine ⟨fun U hu ↦ ?_⟩
    obtain ⟨V, hv, hd, h⟩ := CozeroComplementedSpace.out _ (hu.preimage continuous_base)
    exact ⟨foot ⁻¹' V, hv.preimage continuous_foot,
      disjoint_left.mpr fun {x} hx hx' ↦ disjoint_left.mp hd (show foot x ∈ base ⁻¹' U from
        (cozero_site hu x).mpr hx) hx', dense_of_trace h⟩

end Space

end TopologyByExample.CoreCube
