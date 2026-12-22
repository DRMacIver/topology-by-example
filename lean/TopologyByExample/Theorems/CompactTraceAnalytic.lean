/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTraceEscape
public import TopologyByExample.Theorems.CompactTraceRamsey
public import TopologyByExample.Theorems.CompactTraceTree
import Mathlib.Tactic.TypeStar

/-!
# Analytic compact traces are countably generated

For a sequence in a compactly coherent k-Menger space, the analytic
parametrisation and the open-cover argument give incompatible trees
unless the compact traces have a countable cofinal family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TallIdeal

namespace TopologyByExample.CoverGames.compactTraces

variable {X : Type*} [TopologicalSpace X] {f : ℕ → X}

/-- Countably generated compact traces form a countable union of closed cubes. -/
theorem analytic_of_countablyGenerated (h : Ideals.CountablyGenerated (compactTraces f)) :
    MeasureTheory.AnalyticSet (codes (compactTraces f)) := by
  obtain ⟨A, ha, hc⟩ := h
  have he : codes (compactTraces f) =
      ⋃ n, ⋂ i ∈ (A n)ᶜ, {x : ℕ → Bool | x i = false} := by
    ext x
    constructor
    · intro hx
      obtain ⟨n, hn⟩ := hc _ hx
      exact mem_iUnion.mpr ⟨n, mem_iInter₂.mpr fun i hi ↦
        Bool.eq_false_iff.mpr fun ht ↦ hi (hn ht)⟩
    intro hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    refine mono (t := A n) ?_ (ha n)
    intro i hi
    by_contra hm
    exact Bool.false_ne_true ((show x i = false from mem_iInter₂.mp hn i hm).symm.trans hi)
  rw [he]
  have : PolishSpace (ℕ → Bool) := {}
  exact MeasureTheory.AnalyticSet.iUnion fun n ↦ IsClosed.analyticSet
    (isClosed_biInter fun i _ ↦ isClosed_eq (continuous_apply i) continuous_const)

variable [CompactlyCoherentSpace X]

/-- Analyticity of the compact traces of a sequence in a compactly coherent
k-Menger space is equivalent to countable generation by inclusion. -/
theorem analytic_iff_countablyGenerated (h : Wins .compact .fin .sequence X) :
    MeasureTheory.AnalyticSet (codes (compactTraces f)) ↔
      Ideals.CountablyGenerated (compactTraces f) := by
  refine ⟨fun ha ↦ ?_, analytic_of_countablyGenerated⟩
  by_cases hu : univ ∈ compactTraces f
  · exact ⟨fun _ ↦ univ, fun _ ↦ hu, fun s _ ↦ ⟨0, subset_univ s⟩⟩
  have law : Law (compactTraces f) :=
    ⟨hu, fun hst ht ↦ mono hst ht, fun hs ht ↦ union hs ht, fun hf ↦ finite _ hf⟩
  obtain ⟨p⟩ := param_exists law ha
  by_contra hn
  obtain ⟨a, hfin, hall⟩ := Ideals.exists_bounded_tree p hn
    (fun b ↦ ∀ K : Set X, IsCompact K → {i | f (b i) ∈ K}.Finite)
    fun _ hs ↦ exists_escaping_subset h ha hs
  obtain ⟨q, hq⟩ := exists_escaping_path h (fun s i ↦ f (a s i)) hfin
  obtain ⟨s, ⟨K, hk, hs⟩, ht⟩ := hall q
  exact hq ⟨K, hk, fun n ↦ hs (mem_image_of_mem _ (ht n))⟩

/-- For an enumeration of a compactly coherent k-Menger space, analyticity
of the compact traces characterises hemicompactness. -/
theorem analytic_iff_hemicompact (h : Wins .compact .fin .sequence X)
    (hf : Function.Surjective f) :
    MeasureTheory.AnalyticSet (codes (compactTraces f)) ↔ CompactTests.Hemicompact X := by
  rw [analytic_iff_countablyGenerated h]
  constructor
  · rintro ⟨A, ha, hc⟩
    choose K hk hs using fun n ↦ (show ∃ C : Set X, IsCompact C ∧ f '' A n ⊆ C from ha n)
    refine ⟨K, hk, fun C hC ↦ ?_⟩
    obtain ⟨n, hn⟩ := hc (f ⁻¹' C) ⟨C, hC, image_preimage_subset _ _⟩
    exact ⟨n, (image_preimage_eq C hf).symm.subset.trans ((image_mono hn).trans (hs n))⟩
  intro hh
  obtain ⟨K, hk, hc⟩ := hh.out
  refine ⟨fun n ↦ f ⁻¹' K n, fun n ↦ ⟨_, hk n, image_preimage_subset _ _⟩, ?_⟩
  rintro s ⟨C, hC, hs⟩
  obtain ⟨n, hn⟩ := hc C hC
  exact ⟨n, image_subset_iff.mp (hs.trans hn)⟩

end TopologyByExample.CoverGames.compactTraces
