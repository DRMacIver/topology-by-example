/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactFiniteDichotomy
public import TopologyByExample.Theorems.CompactTraceAnalytic
import all TopologyByExample.Theorems.CompactGameBounds
import TopologyByExample.Theorems.CoverPairs
import Mathlib.Tactic.TypeStar

/-!
# Analytic traces under the P-ideal dichotomy

A diagonalisation against countably many compact bounds provides a P-ideal.
The dichotomy yields a relatively compact exhaustion. The escape theorem
then enlarges its terms to compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem bounds_on_countable
    (ht : ∀ f : ℕ → X, Ideals.CountablyGenerated (compactTraces f))
    {Y : Set X} (hc : Y.Countable) (hne : Y.Nonempty) :
    ∃ C : ℕ → Set X, (∀ m, IsCompact (C m)) ∧ ∀ K : Set X, IsCompact K → ∃ m, Y ∩ K ⊆ C m := by
  obtain ⟨f, rfl⟩ := hc.exists_eq_range hne
  obtain ⟨A, ha, hco⟩ := ht f
  choose C hC hs using fun m ↦ (show ∃ K : Set X, IsCompact K ∧ f '' A m ⊆ K from ha m)
  refine ⟨C, hC, fun K hk ↦ ?_⟩
  obtain ⟨m, hm⟩ := hco (f ⁻¹' K) ⟨K, hk, image_preimage_subset _ _⟩
  refine ⟨m, ?_⟩
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact hs m (mem_image_of_mem _ (hm hi))

/-- Countable generation on each sequence gives upper bounds modulo finite
for sequences of compact-finite sets. -/
theorem compactFinite.directed_of_countablyGenerated [CompactlyCoherentSpace X]
    [LindelofSpace X] (ht : ∀ f : ℕ → X, Ideals.CountablyGenerated (compactTraces f)) :
    DirectedModFinite (compactFinite X) := by
  intro D hd
  rcases (⋃ n, D n).eq_empty_or_nonempty with he | hne
  · refine ⟨∅, fun _ _ ↦ finite_empty.subset inter_subset_left, fun n ↦ finite_empty.subset ?_⟩
    intro x hx
    rw [← he]
    exact mem_iUnion.mpr ⟨n, hx.1⟩
  obtain ⟨C, hc, hco⟩ := bounds_on_countable ht
    (countable_iUnion fun n ↦ compactFinite.countable (hd n)) hne
  let B := ⋃ n, D n \ ⋃ m ∈ Iic n, C m
  refine ⟨B, ?_, ?_⟩
  · intro K hk
    obtain ⟨m, hm⟩ := hco K hk
    refine ((finite_Iio m).biUnion (fun n _ ↦ hd n K hk)).subset ?_
    intro x hx
    obtain ⟨n, hn, hx'⟩ := mem_iUnion.mp hx.1
    have hlt : n < m := lt_of_not_ge fun hmn ↦ hx'
      (mem_iUnion₂.mpr ⟨m, hmn, hm ⟨mem_iUnion.mpr ⟨n, hn⟩, hx.2⟩⟩)
    exact mem_iUnion₂.mpr ⟨n, hlt, hn, hx.2⟩
  intro n
  refine ((finite_Iic n).biUnion (fun m _ ↦ hd n (C m) (hc m))).subset ?_
  intro x hx
  have hmem : x ∈ ⋃ m ∈ Iic n, C m := by
    by_contra hn
    exact hx.2 (mem_iUnion.mpr ⟨n, hx.1, hn⟩)
  obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp hmem
  exact mem_iUnion₂.mpr ⟨m, hm, hx.1, hxm⟩

variable [CompactlyCoherentSpace X]

/-- When all compact traces are analytic, every relatively compact subset
of a compactly coherent k-Menger space has a compact bound. -/
theorem CompactBounds.of_analytic_traces (h : Wins .compact .fin .sequence X)
    (ha : ∀ f : ℕ → X, MeasureTheory.AnalyticSet (TallIdeal.codes (compactTraces f))) :
    CompactBounds X := by
  intro B hb
  refine compact_of_sequence_bounds h.countable fun f hf ↦ ?_
  by_cases hu : univ ∈ compactTraces f
  · obtain ⟨C, hc, hs⟩ := hu
    exact ⟨C, hc, by rwa [image_univ] at hs⟩
  obtain ⟨a, -, hfin⟩ := compactTraces.exists_escaping_subset h (ha f) hu
  obtain ⟨s, -, hi, K, hk, hs⟩ :=
    compactTraces.tall_kOne (fun n ↦ hf (a n)) hb univ infinite_univ
  exact (hi ((hfin K hk).subset (image_subset_iff.mp hs))).elim

/-- Under the P-ideal dichotomy on its underlying set, a compactly coherent
k-Menger space with analytic compact traces for every sequence is σ-compact. -/
theorem sigmaCompact_of_dichotomy (pid : PIdealDichotomy X)
    (h : Wins .compact .fin .sequence X)
    (ha : ∀ f : ℕ → X, MeasureTheory.AnalyticSet (TallIdeal.codes (compactTraces f))) :
    SigmaCompactSpace X := by
  have : LindelofSpace X := menger_lindelof h.point_finite
  have hp := compactFinite.directed_of_countablyGenerated fun f ↦
    (compactTraces.analytic_iff_countablyGenerated h).mp (ha f)
  have := compactFinite.sigmaRelative pid hp
  exact (CompactBounds.of_analytic_traces h ha).sigma

end TopologyByExample.CoverGames
