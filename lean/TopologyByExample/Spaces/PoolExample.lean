/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionGaps
public import TopologyByExample.Spaces.PoolCovers
public import TopologyByExample.Spaces.PoolPrediction
public import TopologyByExample.Spaces.PoolRows
public import TopologyByExample.Spaces.PoolTower
public import TopologyByExample.Theorems.SmallCompactRothberger

/-!
# A compactly coherent k-Menger space below the dominating number

Prediction supplies the filter gaps. The upper bound on the cofinality of
compacta then gives the selection property when the dominating number exceeds
the first uncountable cardinal. Stationary escape is an explicit hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.LabelledLadders

open CardinalCharacteristics CoverGames SelectionPrinciples

/-- Stationary escape forces the bounding number to be the first uncountable cardinal. -/
theorem StationaryEscape.bounding (h : StationaryEscape) :
    boundingNumber = Cardinal.aleph 1 :=
  h.predictor.choose_spec.bounding

/-- The finite pools yield a compactly coherent k-Menger counterexample to
groupable subcovers and to the existence of an ordinary Menger strategy. -/
theorem Pools.Predicts.counterexample {o : Pools} (hp : o.Predicts)
    (hd : Cardinal.aleph 1 < dominatingNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactlyCoherentSpace X ∧
      Wins .compact .fin .sequence X ∧ ¬OmegaChooseGroupable X ∧
      ¬Wins .point .fin .history X ∧
      (Cardinal.aleph 1 < meagreCoveringNumber → Wins .compact .one .sequence X) := by
  obtain ⟨B, F, hl⟩ := o.exists_labels
  obtain ⟨d, hf, hg⟩ := Pools.exists_system hp hl
  refine ⟨Point d, inferInstance, inferInstance, kMenger d hd,
    not_groupable hf hg, not_strategic hf hg, fun hm ↦ ?_⟩
  obtain ⟨_, C, hι, hc, hco⟩ := compact_cofinality d
  exact kRothberger_of_small_cofinality (kLindelof d) C hc hco (hι.trans_lt hm)

/-- With stationary escape and a strict gap between the bounding and dominating
numbers, a compactly coherent k-Menger space can have an open ω-cover without
a groupable subcover and fail to be strategically Menger. Above the first
uncountable cardinal, the covering number of category gives single selections. -/
theorem StationaryEscape.counterexample (h : StationaryEscape)
    (hd : boundingNumber < dominatingNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactlyCoherentSpace X ∧
      Wins .compact .fin .sequence X ∧ ¬OmegaChooseGroupable X ∧
      ¬Wins .point .fin .history X ∧
      (Cardinal.aleph 1 < meagreCoveringNumber → Wins .compact .one .sequence X) :=
  h.predictor.choose_spec.counterexample (h.bounding ▸ hd)

end TopologyByExample.LabelledLadders
