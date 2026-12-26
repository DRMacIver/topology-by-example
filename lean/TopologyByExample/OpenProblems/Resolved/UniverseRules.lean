/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.AlphaImplications
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.DistributivityCompactum
public import TopologyByExample.Theorems.TowerAlpha
public import TopologyByExample.Theorems.TowerPerfectlyNormal
public import TopologyByExample.Theorems.TowerTreeCompactum

/-!
# Cardinal hypotheses deciding catalogue statements

The results on the tower, bounding and distributivity numbers are applied to TBE-OP-4864,
TBE-OP-4944, TBE-OP-4999 and TBE-OP-11573.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.UniverseRules

open CardinalCharacteristics FrontierMined TopologicalAlternatives

/-- TBE-OP-4864 fails if `ℵ₁ < 𝔱`. -/
theorem not_op4864_of_lt_towerNumber (ht : ℵ₁ < towerNumber) :
    ¬OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rintro ⟨X, _, _, hX, _⟩
  exact hX (compactSpace_of_countablyCompact_perfectlyNormal_of_lt_towerNumber ht)

/-- TBE-OP-4999 fails if and only if every separable sequentially compact compact Hausdorff space
has at most `𝔠` points. -/
theorem not_op4999_iff :
    ¬CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 ↔
      SeparableSeqCompactCardinality := by
  constructor
  · intro h X _ _ _ _ _
    by_contra hX
    exact h ⟨X, _, hX, inferInstance, inferInstance, inferInstance, inferInstance⟩
  · rintro h ⟨X, _, hX, _, _, _, _⟩
    exact hX (h X)

/-- If TBE-OP-4999 fails then `2 ^ 𝔱 = 𝔠`. -/
theorem two_pow_towerNumber_of_not_op4999
    (h : ¬CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0) :
    2 ^ towerNumber = 𝔠 :=
  (not_op4999_iff.mp h).two_pow_towerNumber

/-- TBE-OP-4999 holds if `𝔱 = 𝔠`. -/
theorem op4999_of_towerNumber_eq (h : towerNumber = 𝔠) :
    CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  not_not.mp fun hn ↦
    not_separableSeqCompactCardinality_of_towerNumber_eq h (not_op4999_iff.mp hn)

/-- TBE-OP-4999 holds under the continuum hypothesis. -/
theorem op4999_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  not_not.mp fun hn ↦ not_separableSeqCompactCardinality_of_ch h (not_op4999_iff.mp hn)

/-- TBE-OP-4999 holds if `𝔠 < 2 ^ ℵ₁`. -/
theorem op4999_of_lt_two_pow (h : (𝔠 : Cardinal.{0}) < 2 ^ ℵ₁) :
    CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 :=
  not_not.mp fun hn ↦
    not_separableSeqCompactCardinality_of_lt_two_pow h (not_op4999_iff.mp hn)

/-- If TBE-OP-4944 fails then `𝔠 < 2 ^ 𝔥`. -/
theorem lt_two_pow_distributivityNumber_of_not_op4944
    (h : ¬CompactHausdorffFrontierCardAtMostCNotSeqCompact) : 𝔠 < 2 ^ distributivityNumber := by
  refine ContinuumSizeSequences.lt_two_pow_distributivityNumber fun X _ _ _ hX ↦ ?_
  by_contra hn
  exact h ⟨X, _, inferInstance, inferInstance, hX, hn⟩

/-- TBE-OP-11573 fails if `𝔱 = 𝔟`. -/
theorem not_twoOne_of_towerNumber_eq (h : towerNumber = CardinalCharacteristics.boundingNumber) :
    ¬AlphaImplications.twoOne := fun ht ↦
  have ⟨X, _, _, h2, h1⟩ := Alpha.exists_two_not_one_of_towerNumber_eq h
  h1 (ht X h2)

/-- TBE-OP-11573 fails if `𝔟 = ℵ₁`. -/
theorem not_twoOne_of_boundingNumber_eq (h : CardinalCharacteristics.boundingNumber = ℵ₁) :
    ¬AlphaImplications.twoOne := fun ht ↦
  have ⟨X, _, _, h2, h1⟩ := Alpha.exists_two_not_one_of_boundingNumber_eq h
  h1 (ht X h2)

end TopologyByExample.OpenProblems.UniverseRules
