/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IntermediateCovers
public import TopologyByExample.Theorems.CompatibleIndices
import TopologyByExample.Theorems.NormalDimension
import Mathlib.Topology.UrysohnsLemma

/-!
# Compatible continuous choices from weak infinite dimension

An earlier label can be replaced by any smaller index if compatibility
has first been required for all preceding indices. A later label can
always be increased by monotonicity. This makes the intermediate choices
given by binary covers sufficient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.WeaklyInfiniteDimensionalSpace

variable {X : Type*} [TopologicalSpace X] [ParacompactSpace X] [WeaklyInfiniteDimensionalSpace X]

/-- On a paracompact weakly infinite-dimensional space each sequence of
increasing covers admits compatible open sets reaching every point at
arbitrarily large indices. -/
theorem compatible_opens {E : ℕ → ℕ → Set X} (ho : ∀ i j, IsOpen (E i j))
    (hc : ∀ i x, ∃ j, x ∈ E i j) (hm : ∀ i, Monotone (E i)) :
    ∃ V : ℕ → Set X, (∀ i, IsOpen (V i)) ∧ (∀ x m, ∃ i ≥ m, x ∈ V i) ∧
      ∀ i j, i < j → V i ∩ V j ⊆ E i j := by
  have : NormalSpace X := PolishSpaces.normalSpace_of_weaklyInfiniteDimensional
  let D (i j : ℕ) := ⋂ k ∈ Iic i, E k j
  have hd (i j) : IsOpen (D i j) := (finite_Iic i).isOpen_biInter fun k _ ↦ ho k j
  have hd' (i x) : ∃ j, x ∈ D i j := by
    choose l hl using fun k ↦ hc k x
    obtain ⟨j, hj⟩ := ((finite_Iic i).image l).bddAbove
    exact ⟨j, mem_iInter₂.mpr fun k hk ↦ hm k (hj (mem_image_of_mem l hk)) (hl k)⟩
  have hd'' (i) : Monotone (D i) :=
    fun _ _ h ↦ iInter₂_mono fun k _ ↦ hm k h
  obtain ⟨A, hle, ha⟩ := HasPropertyC.rows hd hd' hd''
  obtain ⟨W, hw, hs, hdis, hcov⟩ := intermediate_often (fun n ↦ (A n).U)
    (fun n ↦ (A n).opened) (fun n ↦ (A n).cover) (fun n ↦ (A n).finite)
  have step (n m) (h : n < m) (i j x) (hi : x ∈ W n i) (hj : x ∈ W m j) :
      i < j ∧ x ∈ E i j := by
    obtain ⟨k, hik, hk⟩ := (hs n i x hi).2
    obtain ⟨l, hlj, hl⟩ := (hs m j x hj).1
    obtain ⟨hkl, hh⟩ := ha n m h k l x hk hl
    exact ⟨(hik.trans_lt hkl).trans_le hlj, hm i hlj (mem_iInter₂.mp hh i hik)⟩
  refine ⟨fun i ↦ ⋃ n, W n i, fun i ↦ isOpen_iUnion fun n ↦ hw n i, ?_, ?_⟩
  · intro x m
    obtain ⟨n, hn, i, hi⟩ := hcov x m
    obtain ⟨j, hji, hj⟩ := (hs n i x hi).1
    exact ⟨i, hn.trans ((hle n j x hj).trans hji), mem_iUnion.mpr ⟨n, hi⟩⟩
  · rintro i j hij x ⟨hi, hj⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hi
    obtain ⟨m, hm⟩ := mem_iUnion.mp hj
    rcases lt_trichotomy n m with hlt | rfl | hgt
    · exact (step n m hlt i j x hn hm).2
    · exact (disjoint_left.mp (hdis n hij.ne) hn hm).elim
    · exact (hij.asymm (step m n hgt j i x hm hn).1).elim

/-- Paracompact weakly infinite-dimensional spaces admit compatible
continuous choices for arbitrary increasing open covers. -/
theorem hasCompatibleIndices : HasCompatibleIndices X := by
  have : NormalSpace X := PolishSpaces.normalSpace_of_weaklyInfiniteDimensional
  intro E ho hc hm
  obtain ⟨V, hv, he, hV⟩ := compatible_opens ho hc hm
  obtain ⟨K, hk, hs, hcov⟩ := HasPropertyC.shrink_often hv he
  choose f hz hone hb using fun i ↦ exists_continuous_zero_one_of_isClosed
    (hv i).isClosed_compl (hk i) (disjoint_left.mpr fun _ hx hy ↦ hx (hs i hy))
  refine ⟨fun i x ↦ ⟨f i x, hb i x⟩, fun i ↦ (f i).continuous.subtype_mk _, ?_, ?_⟩
  · intro x m
    obtain ⟨i, hi, hx⟩ := hcov x m
    exact ⟨i, hi, Subtype.ext (hone i hx)⟩
  · intro x i j hij hi hj
    exact hV i j hij ⟨by_contra fun hx ↦ hi (Subtype.ext (hz i hx)),
      by_contra fun hx ↦ hj (Subtype.ext (hz j hx))⟩

end TopologyByExample.WeaklyInfiniteDimensionalSpace
