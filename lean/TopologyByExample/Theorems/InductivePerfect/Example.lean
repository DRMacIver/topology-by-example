/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InductivePerfect.Rows
public import TopologyByExample.Theorems.InductivePerfect.Restrict

/-!
# A compact-covering projection with no closed restriction

Restrict the square example to a Bernstein subspace of the interval.
The projection still lifts all countable compact subsets, which now
exhausts the compact subsets. Its vertical fibers remain compact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps.Restriction

open scoped unitInterval OnePoint

/-- Restrict the original square relation to the selected base. -/
def strip (Y : Set I) : Set (Y × I) := restrictBase square Y

theorem compact_vertical (Y : Set I) (y : Y) :
    IsCompact {x : strip Y | x.val.1 = y} :=
  compact_fiber (enlarged_compact injective_ternary
    (continuous_ternary.comp continuous_heights) fibers_compact y.val)

theorem projection_continuous (Y : Set I) :
    Continuous (fun x : strip Y ↦ x.val.1) :=
  continuous_fst.comp continuous_subtypeVal

theorem projection_surjective (Y : Set I) :
    Surjective (fun x : strip Y ↦ x.val.1) :=
  (square_countable_lifts.restrictBase Y).surjective

theorem lift_compact {Y : Set I} (hb : Base Y) (K : Set Y) (hk : IsCompact K) :
    ∃ L : Set (strip Y), IsCompact L ∧ (fun x : strip Y ↦ x.val.1) '' L = K :=
  lifts_iff.mp (square_countable_lifts.restrictBase Y K hk (hb.small K hk))

/-- No subspace projects onto the base by a closed map. -/
theorem closed_surjection_absent {Y : Set I} (hb : Base Y) (S : Set (strip Y)) :
    ¬(IsClosedMap (fun x : S ↦ x.val.val.1) ∧ Surjective (fun x : S ↦ x.val.val.1)) := by
  rintro ⟨hc, hs⟩
  exact no_closed_parametrization hb (fun x : S ↦ x.val.val.1) (fun x : S ↦ x.val.val.2)
    (fun x ↦ x.val.property)
    (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)) hc hs

end TopologyByExample.MichaelMaps.Restriction
