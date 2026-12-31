/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterRows.Covers
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Clopen separation and countable paracompactness from common closure points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

namespace CommonClosure

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [SecondCountableTopology Y]
  {e : X → Y}

/-- Take all pieces of a partition that miss the second closed set. -/
theorem ultranormal (h : CommonClosure e) (hi : Function.Injective e)
    (he : Continuous e) : UltranormalSpace X := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  let U (n : ℕ) := if n = 0 then Aᶜ else Bᶜ
  have ho (n : ℕ) : IsOpen (U n) := by
    unfold U
    split
    · exact ha.isOpen_compl
    · exact hb.isOpen_compl
  have hc : ⋃ n, U n = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x ∈ A
    · exact ⟨1, show x ∈ Bᶜ from disjoint_left.mp hd hx⟩
    · exact ⟨0, show x ∈ Aᶜ from hx⟩
  obtain ⟨V, hv, hvu, hvd, hsub⟩ := h.partition hi he U ho hc
  let W := ⋃ i, ⋃ (_ : V i ⊆ Bᶜ), V i
  have hw : IsOpen W := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (hv i).isOpen
  have hw' : IsClosed W := by
    apply isOpen_compl_iff.mp
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨i, hix⟩ := mem_iUnion.mp (hvu.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
    refine mem_of_superset ((hv i).isOpen.mem_nhds hix) fun y hy h ↦ ?_
    obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp h
    by_cases e : i = j
    · exact hx (mem_iUnion₂.mpr ⟨j, hj, e ▸ hix⟩)
    · exact disjoint_left.mp (hvd e) hy hyj
  refine ⟨W, ⟨hw', hw⟩, fun x hx ↦ ?_, fun x hx h ↦ ?_⟩
  · obtain ⟨i, hix⟩ := mem_iUnion.mp (hvu.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
    obtain ⟨n, hn⟩ := hsub i
    refine mem_iUnion₂.mpr ⟨i, ?_, hix⟩
    unfold U at hn
    split at hn
    · exact (hn hix hx).elim
    · exact hn
  · obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp h
    exact hi hx' hx

/-- A disjoint open refinement covering the space is locally finite. -/
theorem countably_paracompact (h : CommonClosure e) (hi : Function.Injective e)
    (he : Continuous e) : CountablyParacompactSpace X := by
  refine ⟨fun U hc ho hu ↦ ?_⟩
  rcases isEmpty_or_nonempty X with h₀ | ⟨⟨x⟩⟩
  · exact ⟨∅, by simp, eq_univ_of_forall fun x ↦ isEmptyElim x, fun x ↦ isEmptyElim x, by simp⟩
  obtain ⟨W, hw, _⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hu]; trivial)
  obtain ⟨V, rfl⟩ := hc.exists_eq_range ⟨W, hw⟩
  rw [sUnion_range] at hu
  obtain ⟨T, ht, htu, hd, hs⟩ := h.partition hi he V (forall_mem_range.mp ho) hu
  refine ⟨range T, forall_mem_range.mpr fun i ↦ (ht i).isOpen,
    by rw [sUnion_range, htu], ?_, ?_⟩
  · intro y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (htu.symm ▸ mem_univ y : y ∈ ⋃ i, T i)
    refine ⟨T i, (ht i).isOpen.mem_nhds hi, (finite_singleton
      (⟨T i, mem_range_self i⟩ : range T)).subset ?_⟩
    rintro ⟨_, j, rfl⟩ ⟨z, hzj, hzi⟩
    have hji : j = i := by_contra fun hn ↦ disjoint_left.mp (hd hn) hzj hzi
    exact Subtype.ext (congrArg T hji)
  · rintro _ ⟨i, rfl⟩
    obtain ⟨n, hn⟩ := hs i
    exact ⟨_, mem_range_self n, hn⟩

end CommonClosure

end

end TopologyByExample.UltrafilterRows
