/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Conj5ClosedCoreMapIntervals
public import TopologyByExample.Theorems.BiconnectedObstructions
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# A closed countable dispersion set from a countable-to-one real map

A biconnected metrizable space admitting a continuous countable-to-one map
to the real line has a closed countable dispersion set. The argument also
works in every completely regular T₁ space. Completeness and separability
are not required.

The map is made bounded by composition with arctangent. Its nontrivial
connected images form pairwise intersecting intervals, and a compact
countable transversal to these intervals pulls back to the required set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5ClosedCoreMap

variable {X : Type*} [TopologicalSpace X]

/-- A map with totally disconnected fibers has nontrivial image on every nontrivial
connected subset. -/
theorem image_nontrivial_of_totallyDisconnected_fibers {f : X → ℝ}
    (hf : ∀ y, IsTotallyDisconnected (f ⁻¹' {y})) {C : Set X}
    (hCc : IsPreconnected C) (hCn : C.Nontrivial) : (f '' C).Nontrivial := by
  by_contra hn
  have hs : (f '' C).Subsingleton := Set.not_nontrivial_iff.mp hn
  obtain ⟨x, hx⟩ := hCn.nonempty
  apply hCn.not_subsingleton
  apply hf (f x) C _ hCc
  exact fun y hy ↦ hs (mem_image_of_mem f hy) (mem_image_of_mem f hx)

/-- A bounded continuous real map with totally disconnected fibers has a compact
countable set of values whose preimage disperses a biconnected space. -/
theorem exists_compact_countable_transversal_of_bounded_map [BiconnectedSpace X]
    {f : X → ℝ} (hf : Continuous f)
    (hft : ∀ y, IsTotallyDisconnected (f ⁻¹' {y})) {a b : ℝ}
    (hbound : ∀ x, f x ∈ Icc a b) :
    ∃ L : Set ℝ, IsCompact L ∧ L.Countable ∧ IsTotallyDisconnected (f ⁻¹' L)ᶜ := by
  classical
  by_cases ht : IsTotallyDisconnected (univ : Set X)
  · exact ⟨∅, isCompact_empty, countable_empty, by simpa using ht⟩
  let ι := {C : Set X // IsPreconnected C ∧ C.Nontrivial}
  have hι : Nonempty ι := by
    rw [IsTotallyDisconnected] at ht
    push Not at ht
    obtain ⟨C, _, hc, hn⟩ := ht
    exact ⟨⟨C, hc, hn⟩⟩
  let s (i : ι) := f '' i.val
  have hc (i : ι) : IsPreconnected (s i) := i.property.1.image f hf.continuousOn
  have hn (i : ι) : (s i).Nontrivial :=
    image_nontrivial_of_totallyDisconnected_fibers hft i.property.1 i.property.2
  have hb (i : ι) : s i ⊆ Icc a b := by
    rintro y ⟨x, _, rfl⟩
    exact hbound x
  have hi (i j : ι) : (s i ∩ s j).Nonempty := by
    have hmeet : (i.val ∩ j.val).Nonempty := by
      by_contra h
      have hd := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp h)
      exact (BiconnectedSpace.subsingleton_or_subsingleton i.property.1 j.property.1 hd).elim
        i.property.2.not_subsingleton j.property.2.not_subsingleton
    obtain ⟨x, hxi, hxj⟩ := hmeet
    exact ⟨f x, mem_image_of_mem f hxi, mem_image_of_mem f hxj⟩
  obtain ⟨L, hLc, hLn, hL⟩ := exists_compact_countable_meeting_intervals s hc hn hb hi
  refine ⟨L, hLc, hLn, ?_⟩
  intro C hC hCc
  by_contra hCn
  have hnC : C.Nontrivial := Set.not_subsingleton_iff.mp hCn
  obtain ⟨y, ⟨x, hxC, rfl⟩, hxL⟩ := hL ⟨C, hCc, hnC⟩
  exact hC hxC hxL

omit [TopologicalSpace X] in
/-- Countable fibers pull back countable sets to countable sets. -/
theorem countable_preimage_of_countable_fibers {f : X → ℝ}
    (hf : ∀ y, (f ⁻¹' {y}).Countable) {L : Set ℝ} (hL : L.Countable) :
    (f ⁻¹' L).Countable := by
  have he : f ⁻¹' L = ⋃ y ∈ L, f ⁻¹' {y} := by
    ext x
    simp
  rw [he]
  exact hL.biUnion fun y _ ↦ hf y

/-- A countable-to-one real map gives a closed countable dispersion set in every
completely regular T₁ biconnected space. -/
theorem exists_closed_countable_dispersion_of_continuous_countable_fibers
    [T35Space X] [BiconnectedSpace X] {f : X → ℝ} (hf : Continuous f)
    (hcount : ∀ y, (f ⁻¹' {y}).Countable) :
    ∃ D : Set X, IsClosed D ∧ D.Countable ∧ IsTotallyDisconnected Dᶜ := by
  let g := Real.arctan ∘ f
  have hg : Continuous g := Real.continuous_arctan.comp hf
  have hgc (y : ℝ) : (g ⁻¹' {y}).Countable := by
    by_cases hn : (g ⁻¹' {y}).Nonempty
    · obtain ⟨x, hx⟩ := hn
      apply (hcount (f x)).mono
      intro z hz
      exact Real.arctan_injective (hz.trans hx.symm)
    · rw [not_nonempty_iff_eq_empty.mp hn]
      exact countable_empty
  have hgt (y : ℝ) : IsTotallyDisconnected (g ⁻¹' {y}) := (hgc y).isTotallyDisconnected
  have hb (x : X) : g x ∈ Icc (-(Real.pi / 2)) (Real.pi / 2) :=
    ⟨(Real.neg_pi_div_two_lt_arctan (f x)).le, (Real.arctan_lt_pi_div_two (f x)).le⟩
  obtain ⟨L, hLc, hLn, hLt⟩ := exists_compact_countable_transversal_of_bounded_map hg hgt hb
  exact ⟨g ⁻¹' L, hLc.isClosed.preimage hg,
    countable_preimage_of_countable_fibers hgc hLn, hLt⟩

/-- In particular, a metrizable biconnected space with a continuous countable-to-one
real map has a closed countable dispersion set. -/
theorem exists_closed_countable_dispersion_of_metrizable_countable_to_one_real_map
    [MetrizableSpace X] [BiconnectedSpace X] {f : X → ℝ} (hf : Continuous f)
    (hcount : ∀ y, (f ⁻¹' {y}).Countable) :
    ∃ D : Set X, IsClosed D ∧ D.Countable ∧ IsTotallyDisconnected Dᶜ :=
  exists_closed_countable_dispersion_of_continuous_countable_fibers hf hcount

end TopologyByExample.Conj5ClosedCoreMap
