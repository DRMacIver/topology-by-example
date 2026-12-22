/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionGame
public import TopologyByExample.Theorems.CompactTraceAnalytic
import all TopologyByExample.Spaces.CompactSelectionGame

/-!
# Countable generation of traces on every sequence of labelled points

The range lies below some empty ladder stage. The finite unions of earlier
pieces suffice to bound all compact traces on that range. There are only
countably many of these unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics CoverGames

/-- Every sequence in a labelled ladder space has countably generated
compact traces, regardless of selection hypotheses. -/
theorem countablyGenerated_traces {d : System} (f : ℕ → Point d) :
    Ideals.CountablyGenerated (compactTraces f) := by
  classical
  obtain ⟨c, hc⟩ := exists_bound_of_countable (countable_range (fun n ↦ (f n).idx))
  obtain ⟨a, ha, he, hcl⟩ := d.quiet fun _ ↦ c
  have hf (n) : (f n).idx < a :=
    (show (f n).idx < c from hc (mem_range_self n)).trans (hcl ⊥ ha.bot_lt)
  obtain ⟨s, hs⟩ := (countable_lists a).exists_surjective
    ⟨∅, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  let C (n : ℕ) := ⋃ i ∈ (s n).val, piece d i
  have hC (n) : IsCompact (C n) :=
    (s n).val.finite_toSet.isCompact_biUnion fun i _ ↦ compact_piece i
  refine ⟨fun n ↦ f ⁻¹' C n, fun n ↦ ⟨C n, hC n, image_preimage_subset _ _⟩, ?_⟩
  rintro t ⟨K, hk, ht⟩
  obtain ⟨u, hu, huK⟩ := early_cover hk ha he
  obtain ⟨m, hm⟩ := hs ⟨u, fun i hi ↦ (hu i hi).le⟩
  refine ⟨m, fun n hn ↦ ?_⟩
  obtain ⟨i, hi, hpi⟩ := huK _ (hf n) (ht (mem_image_of_mem _ hn))
  change f n ∈ C m
  unfold C
  rw [hm]
  exact mem_iUnion₂.mpr ⟨i, hi, hpi⟩

/-- Every sequence in the ladder space has analytic compact traces. -/
theorem analytic_traces {d : System} (f : ℕ → Point d) :
    MeasureTheory.AnalyticSet (TallIdeal.codes (compactTraces f)) :=
  compactTraces.analytic_of_countablyGenerated (countablyGenerated_traces f)

end TopologyByExample.LabelledLadders
