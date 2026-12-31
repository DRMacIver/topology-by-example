/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClubDiagonal.Tail
public import TopologyByExample.Spaces.ChartOrdinal.TailCriterion

/-!
# The diagonal of Good's ordinal Dowker space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ClubDiagonal

open GoodManifold OrdinalCombinatorics Order

open GoodDowker

variable (h : ClubGuessingStar)

open TopologicalSpace

/-- The ordinal Dowker space fails to have a Gδ diagonal. -/
theorem ordinal_not_gdelta : ¬ IsGδ (diagonal (OrdinalDowker h)) :=
  not_gdelta (Classical.choice h) stationaryLevels

/-- Every continuous map to a space with Gδ diagonal is eventually constant. -/
theorem ordinal_stable {Y : Type*} [TopologicalSpace Y]
    (f : OrdinalDowker h → Y) (hf : Continuous f) (hd : IsGδ (diagonal Y)) :
    ∃ b : Index, ∀ x y : OrdinalDowker h, b ≤ (x : Index) → b ≤ (y : Index) → f x = f y :=
  final_segment (Classical.choice h) stationaryLevels f hf hd

/-- The stabilizing ordinal works uniformly over all values of a separable
parameter for jointly continuous maps to Hausdorff spaces with Gδ diagonal. -/
theorem ordinal_stable_prod {Y T : Type*} [TopologicalSpace Y] [TopologicalSpace T]
    [SeparableSpace T] [T2Space Y] (f : OrdinalDowker h × T → Y)
    (hf : Continuous f) (hd : IsGδ (diagonal Y)) :
    ∃ b : Index, ∀ x y : OrdinalDowker h, b ≤ (x : Index) → b ≤ (y : Index) →
      ∀ t, f (x,t) = f (y,t) :=
  stable_prod (Classical.choice h) stationaryLevels f hf hd

end TopologyByExample.ClubDiagonal
