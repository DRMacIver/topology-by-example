/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Embedding
public import TopologyByExample.Theorems.MichaelMaps.Transport
public import TopologyByExample.Theorems.MichaelMaps.NoLift
public import TopologyByExample.Theorems.MichaelMaps.Countable

/-!
# A countable-compact-covering projection in the unit square

Over the Cantor set the projection reproduces the graph of the admissible
heights. Every other fiber is the whole interval. All countable compact
subsets lift, whereas no compact set projects onto the entire interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

open scoped unitInterval OnePoint

/-- A subspace of the unit square whose projection answers Michael's
countable compact-covering question in the negative. -/
def square : Set (I × I) := enlarge ternary (ternary ∘ heights) exampleGraph

theorem compact_vertical (y : I) : IsCompact {x : square | x.val.1 = y} :=
  compact_fiber (enlarged_compact injective_ternary
    (continuous_ternary.comp continuous_heights) fibers_compact y)

theorem square_countable_lifts : CountableLifts square :=
  countable_lifts.enlarge continuous_ternary injective_ternary
    (continuous_ternary.comp continuous_heights)

theorem square_no_lift : ¬Lifts square univ := by
  intro h
  exact no_full_lift (h.pull continuous_ternary
    (continuous_ternary.comp continuous_heights) (injective_ternary.comp injective_heights))

theorem projection_continuous : Continuous (fun x : square ↦ x.val.1) :=
  continuous_fst.comp continuous_subtypeVal

theorem projection_surjective : Surjective (fun x : square ↦ x.val.1) :=
  square_countable_lifts.surjective

/-- Every countable compact subset lifts to a compact part of the square subspace. -/
theorem lift_countable (K : Set I) (hk : IsCompact K) (hc : K.Countable) :
    ∃ L : Set square, IsCompact L ∧ (fun x : square ↦ x.val.1) '' L = K :=
  lifts_iff.mp (square_countable_lifts K hk hc)

/-- No compact subset projects onto the entire interval. -/
theorem no_compact_surjection :
    ¬∃ L : Set square, IsCompact L ∧ (fun x : square ↦ x.val.1) '' L = univ :=
  fun h ↦ square_no_lift (lifts_iff.mpr h)

end TopologyByExample.MichaelMaps
