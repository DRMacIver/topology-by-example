/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTracePrivate
public import TopologyByExample.Spaces.MooreTraceCuts
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Three supplements to a small base

A suitable base can be chosen simultaneously for complete regularity,
zero-dimensionality and quasi-developability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace

variable {X : Type} [TopologicalSpace X] {B : Set (Set X)} {κ : Cardinal}

private theorem clopens (hb : IsTopologicalBasis B) (hs : #B ≤ κ) (hk : ℵ₀ ≤ κ) :
    ∃ E : Set (Set X), (∀ U ∈ E, IsClopen U) ∧ #E ≤ κ ∧
      (ZeroDimensionalSpace X → IsTopologicalBasis E) := by
  by_cases h : ZeroDimensionalSpace X
  · obtain ⟨E, he, hE, hc⟩ := small_subfamily hb hs hk
      (isTopologicalBasis_isClopen (X := X))
    exact ⟨E, fun _ he' ↦ he he', hc, fun _ ↦ hE⟩
  exact ⟨∅, by simp, by simp, fun hx ↦ (h hx).elim⟩

private theorem cuts (hb : IsTopologicalBasis B) (hs : #B ≤ κ) (hk : ℵ₀ ≤ κ) :
    ∃ E : Set (Set X), (∀ U ∈ E, IsOpen U) ∧ #E ≤ κ ∧
      (CompletelyRegularSpace X → WithCuts B E) := by
  by_cases h : CompletelyRegularSpace X
  · obtain ⟨E, he, hc, hE⟩ := cuts_small hb hs hk
    exact ⟨E, he, hc, fun _ ↦ hE⟩
  exact ⟨∅, by simp, by simp, fun hx ↦ (h hx).elim⟩

private theorem levels (hb : IsTopologicalBasis B) (hs : #B ≤ κ) (hk : ℵ₀ ≤ κ) :
    ∃ E : Set (Set X), (∀ U ∈ E, IsOpen U) ∧ #E ≤ κ ∧
      (QuasiDevelopable X → ∃ D : ℕ → Set (Set X), UniqueLevels D ∧ ∀ n, D n ⊆ E) := by
  by_cases h : QuasiDevelopable X
  · obtain ⟨D, hd, hc⟩ := h.small hb hs hk
    refine ⟨⋃ n, D n, ?_, hc, fun _ ↦ ⟨D, hd, subset_iUnion D⟩⟩
    intro U hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact hd.1 n U hn
  exact ⟨∅, by simp, by simp, fun hx ↦ (h hx).elim⟩

omit [TopologicalSpace X] in
private theorem small_union {C D : Set (Set X)} (hk : ℵ₀ ≤ κ)
    (hc : #C ≤ κ) (hd : #D ≤ κ) : #(C ∪ D : Set (Set X)) ≤ κ :=
  (mk_union_le _ _).trans (add_le_of_le hk hc hd)

theorem suitable (hb : IsTopologicalBasis B) (hs : #B ≤ κ) (hk : ℵ₀ ≤ κ) :
    ∃ E : Set (Set X), IsTopologicalBasis E ∧ #E ≤ κ ∧
      (ZeroDimensionalSpace X → IsTopologicalBasis {U ∈ E | IsClosed U}) ∧
      (CompletelyRegularSpace X → WithCuts E E) ∧
      (QuasiDevelopable X → ∃ D : ℕ → Set (Set X), UniqueLevels D ∧ ∀ n, D n ⊆ E) := by
  obtain ⟨C, hc, hC, hz⟩ := clopens hb hs hk
  obtain ⟨F, hf, hF, hr⟩ := cuts hb hs hk
  obtain ⟨P, hp, hP, hq⟩ := levels hb hs hk
  let E := B ∪ C ∪ F ∪ P
  have hE : IsTopologicalBasis E := by
    refine IsTopologicalBasis.of_isOpen_of_subset ?_ hb (fun _ hv ↦ .inl (.inl (.inl hv)))
    rintro U (((hu | hu) | hu) | hu)
    · exact hb.isOpen hu
    · exact (hc U hu).2
    · exact hf U hu
    exact hp U hu
  refine ⟨E, hE, small_union hk (small_union hk (small_union hk hs hC) hF) hP, ?_, ?_, ?_⟩
  · intro h
    refine IsTopologicalBasis.of_isOpen_of_subset (fun _ hu ↦ hE.isOpen hu.1) (hz h) ?_
    exact fun U hu ↦ ⟨.inl (.inl (.inr hu)), (hc U hu).1⟩
  · intro h x U hu hx
    obtain ⟨W, hw, hwx, hs⟩ := hb.exists_subset_of_mem_open hx (hE.isOpen hu)
    obtain ⟨V, hv, hV⟩ := hr h x W hw hwx
    exact ⟨V, fun r ↦ ⟨.inl (.inr (hv r).1), (hv r).2.1, (hv r).2.2.trans hs⟩, hV⟩
  intro h
  obtain ⟨D, hd, hD⟩ := hq h
  exact ⟨D, hd, fun n _ hu ↦ .inr (hD n hu)⟩

end TopologyByExample.MooreTraces
