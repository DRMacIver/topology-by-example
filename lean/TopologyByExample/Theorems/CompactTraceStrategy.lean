/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTraceAnalytic
import Mathlib.Tactic.TypeStar

/-!
# Compact traces under a winning strategy

The finite character of the layers obtained from a winning strategy
makes each layer closed in the Cantor space. On a countable compactly
coherent space the analytic criterion then gives hemicompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TallIdeal

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A winning strategy in the k-Menger game gives analytic compact traces
for every sequence. -/
theorem compactTraces.analytic_of_strategy (h : Wins .compact .fin .history X) (f : ℕ → X) :
    MeasureTheory.AnalyticSet (codes (compactTraces f)) := by
  obtain ⟨K, hs, hh, hc, hf⟩ := ideal_layers h f
  have he : codes (compactTraces f) = ⋃ n, codes (K n) := by
    ext x
    exact ⟨fun hx ↦ mem_iUnion.mpr (hc _ hx), fun hx ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      exact hs n hn⟩
  rw [he]
  have : PolishSpace (ℕ → Bool) := {}
  refine MeasureTheory.AnalyticSet.iUnion fun n ↦ IsClosed.analyticSet ?_
  apply isOpen_compl_iff.mp
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  have hn : ¬ ∀ t ⊆ decode x, t.Finite → t ∈ K n := fun ht ↦ hx (hf n _ ht)
  push Not at hn
  obtain ⟨t, ht, hfin, hbad⟩ := hn
  refine ⟨⋂ i ∈ t, {y : ℕ → Bool | y i = true}, ?_, hfin.isOpen_biInter
    (fun i _ ↦ by
      change IsOpen ((fun y : ℕ → Bool ↦ y i) ⁻¹' {true})
      exact (isOpen_discrete _).preimage (continuous_apply i)),
    mem_iInter₂.mpr fun i hi ↦ ht hi⟩
  intro y hy hy'
  exact hbad (hh n (t := decode y) (fun i hi ↦ mem_iInter₂.mp hy i hi) hy')

/-- Every countable compactly coherent strategically k-Menger space is hemicompact. -/
theorem hemicompact_of_countable_strategy [Countable X] [CompactlyCoherentSpace X]
    (h : Wins .compact .fin .history X) : CompactTests.Hemicompact X := by
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty, fun _ _ ↦ ⟨0, fun x _ ↦ isEmptyElim x⟩⟩
  | inr he =>
    obtain ⟨f, hf⟩ := exists_surjective_nat X
    exact (compactTraces.analytic_iff_hemicompact h.selection hf).mp
      (compactTraces.analytic_of_strategy h f)

end TopologyByExample.CoverGames
