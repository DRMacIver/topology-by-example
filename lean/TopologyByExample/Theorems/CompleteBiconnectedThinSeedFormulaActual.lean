/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedFormulaDensity
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedFormulaJumps
public import TopologyByExample.Theorems.CompleteBiconnectedCantorCenters
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedData
public import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The explicit completed rows over Cantor space

A geometric sequence provides the tilt and jump weights, and the fixed dense
families of Cantor coordinates and rational heights determine every row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

open Conj5CantorCenters

/-- Cantor space viewed inside the unit interval. -/
def toInterval (x : Horizontal) : BaseInterval :=
  ⟨x.val, cantorSet_subset_unitInterval x.property⟩

/-- The inclusion of Cantor space into the unit interval is continuous. -/
theorem continuous_toInterval : Continuous toInterval :=
  continuous_subtypeVal.subtype_mk _

/-- The inclusion into the unit interval is injective. -/
theorem toInterval_injective : Function.Injective toInterval := by
  intro x y h
  exact Subtype.ext (congrArg (fun z : BaseInterval ↦ z.val) h)

/-- A positive summable weight used for both the tilt and the jumps. -/
def actualWeight (j : ℕ) : ℝ := (1 / 2 : ℝ) ^ j / 64

/-- Every prescribed jump has positive weight. -/
theorem actualWeight_pos (j : ℕ) : 0 < actualWeight j :=
  div_pos (pow_pos (by norm_num) _) (by norm_num)

/-- The actual weights are nonnegative. -/
theorem actualWeight_nonneg (j : ℕ) : 0 ≤ actualWeight j := (actualWeight_pos j).le

/-- The total weight is one thirty-second. -/
theorem hasSum_actualWeight : HasSum actualWeight (1 / 32 : ℝ) := by
  change HasSum (fun j : ℕ ↦ (1 / 2 : ℝ) ^ j / 64) (1 / 32 : ℝ)
  convert (hasSum_geometric_of_abs_lt_one (r := (1 / 2 : ℝ)) (by norm_num)).div_const 64 using 1;
    norm_num [actualWeight]

/-- The actual weights are summable. -/
theorem summable_actualWeight : Summable actualWeight := hasSum_actualWeight.summable

/-- The sum of all actual weights. -/
theorem tsum_actualWeight : ∑' j, actualWeight j = (1 / 32 : ℝ) := hasSum_actualWeight.tsum_eq

/-- The flattened family of tilt centers. -/
def actualBase (j : ℕ) : BaseInterval := toInterval (centerFamily (Nat.unpair j))

/-- The chosen continuous increasing tilt on the unit interval. -/
def actualTilt : BaseInterval → ℝ := tilt actualBase actualWeight

/-- The actual tilt is continuous. -/
theorem continuous_actualTilt : Continuous actualTilt :=
  continuous_tilt actualBase actualWeight_nonneg summable_actualWeight

/-- The actual tilt stays in a fixed small interval. -/
theorem abs_actualTilt_le (x : BaseInterval) : |actualTilt x| ≤ (1 / 32 : ℝ) := by
  simpa only [actualTilt, tsum_actualWeight] using
    abs_tilt_le actualBase actualWeight_nonneg summable_actualWeight x

/-- The Cantor-space restriction of the tilt. -/
def cantorTilt (c : Horizontal) : ℝ := actualTilt (toInterval c)

/-- The Cantor-space tilt is continuous. -/
theorem continuous_cantorTilt : Continuous cantorTilt :=
  continuous_actualTilt.comp continuous_toInterval

/-- The singular points of the radial transformation. -/
def actualCenter (j : ℕ) : ℝ × ℝ :=
  (actualBase j, rowHeight (Nat.unpair j).1 + actualTilt (actualBase j))

/-- All actual singular points have distinct horizontal coordinates. -/
theorem actualBase_injective : Function.Injective actualBase := by
  intro i j h
  have hp := centerFamily_injective (toInterval_injective h)
  have h := congrArg (fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2) hp
  simpa using h

/-- The singular points are distinct. -/
theorem actualCenter_injective : Function.Injective actualCenter := by
  intro i j h
  apply actualBase_injective
  exact Subtype.ext (congrArg Prod.fst h)

/-- The input point on a specified row before applying the transformation. -/
def rowInput (n : ℕ) (c : Horizontal) : ℝ × ℝ := (c, rowHeight n + cantorTilt c)

/-- Every input row depends continuously on the horizontal coordinate. -/
theorem continuous_rowInput (n : ℕ) : Continuous (rowInput n) :=
  continuous_subtypeVal.prodMk (continuous_const.add continuous_cantorTilt)

/-- A prescribed coordinate lies at its own row's singular point. -/
theorem rowInput_center (j : ℕ × ℕ) :
    rowInput j.1 (centerFamily j) = actualCenter (Nat.pair j.1 j.2) := by
  simp [rowInput, actualCenter, actualBase, cantorTilt, toInterval]

/-- The actual lower row endpoint. -/
def actualLower (n : ℕ) (c : Horizontal) : ℝ :=
  lowerHeight actualCenter actualWeight (rowInput n c)

/-- The actual upper row endpoint. -/
def actualUpper (n : ℕ) (c : Horizontal) : ℝ :=
  upperHeight actualCenter actualWeight (rowInput n c)

/-- The actual midpoint height. -/
def actualMidpoint (j : ℕ × ℕ) : ℝ :=
  heightTransform actualCenter actualWeight (actualCenter (Nat.pair j.1 j.2))

/-- Lower row endpoints are lower semicontinuous. -/
theorem lowerSemicontinuous_actualLower (n : ℕ) : LowerSemicontinuous (actualLower n) :=
  (lowerSemicontinuous_lowerHeight actualCenter actualWeight_nonneg summable_actualWeight).comp
    (continuous_rowInput n)

/-- Upper row endpoints are upper semicontinuous. -/
theorem upperSemicontinuous_actualUpper (n : ℕ) : UpperSemicontinuous (actualUpper n) :=
  (upperSemicontinuous_upperHeight actualCenter actualWeight_nonneg summable_actualWeight).comp
    (continuous_rowInput n)

/-- Actual completed intervals are nonempty. -/
theorem actualLower_le_upper (n : ℕ) (c : Horizontal) : actualLower n c ≤ actualUpper n c :=
  lowerHeight_le_upperHeight actualCenter actualWeight_nonneg summable_actualWeight _

/-- The exact lower endpoint of an actual jump. -/
theorem actualLower_center (j : ℕ × ℕ) :
    actualLower j.1 (centerFamily j) = actualMidpoint j - actualWeight (Nat.pair j.1 j.2) := by
  unfold actualLower
  rw [rowInput_center]
  exact lowerHeight_center actualCenter actualCenter_injective actualWeight_nonneg
    summable_actualWeight _

/-- The exact upper endpoint of an actual jump. -/
theorem actualUpper_center (j : ℕ × ℕ) :
    actualUpper j.1 (centerFamily j) = actualMidpoint j + actualWeight (Nat.pair j.1 j.2) := by
  unfold actualUpper
  rw [rowInput_center]
  exact upperHeight_center actualCenter actualCenter_injective actualWeight_nonneg
    summable_actualWeight _

/-- A row input can equal a center only at one of its own coordinates. -/
theorem rowInput_eq_center_iff (n : ℕ) (c : Horizontal) (j : ℕ) :
    rowInput n c = actualCenter j ↔
      n = (Nat.unpair j).1 ∧ c = centerFamily (Nat.unpair j) := by
  constructor
  · intro h
    have hc : c = centerFamily (Nat.unpair j) := Subtype.ext (congrArg Prod.fst h)
    refine ⟨?_, hc⟩
    have ht := congrArg Prod.snd h
    dsimp [rowInput, actualCenter, actualBase, cantorTilt, toInterval] at ht
    rw [hc] at ht
    exact rowHeight_injective (add_right_cancel ht)
  · rintro ⟨rfl, rfl⟩
    rfl

/-- Away from a row's own prescribed coordinates its interval is a singleton. -/
theorem actual_singleton_fiber (n : ℕ) (c : Horizontal)
    (hc : c ∉ range (fun k ↦ centerFamily (n, k))) : actualLower n c = actualUpper n c := by
  have hne : ∀ j, rowInput n c ≠ actualCenter j := by
    intro j hj
    obtain ⟨hn, he⟩ := (rowInput_eq_center_iff n c j).mp hj
    exact hc ⟨(Nat.unpair j).2, by rw [hn, he]⟩
  exact (lowerHeight_eq_of_ne actualCenter actualWeight hne).trans
    (upperHeight_eq_of_ne actualCenter actualWeight hne).symm

/-- Every actual row is compact. -/
theorem compact_actual_band (n : ℕ) : IsCompact (band (actualLower n) (actualUpper n)) := by
  let : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  exact isCompact_completedRow continuous_subtypeVal continuous_cantorTilt actualCenter
    actualWeight_nonneg summable_actualWeight (fun c ↦ abs_actualTilt_le (toInterval c)) _

/-- Different actual completed rows are disjoint. -/
theorem disjoint_actual_band : Pairwise (fun n m ↦ Disjoint
    (band (actualLower n) (actualUpper n)) (band (actualLower m) (actualUpper m))) := by
  intro n m hnm
  exact disjoint_completedRows Subtype.val cantorTilt actualCenter actualWeight_nonneg
    summable_actualWeight (fun h ↦ hnm (rowHeight_injective h))

/-- Every actual row has vertical oscillation at most one. -/
theorem actual_vertical_bound (n : ℕ) (p : Ambient)
    (hp : p ∈ band (actualLower n) (actualUpper n)) (q : Ambient)
    (hq : q ∈ band (actualLower n) (actualUpper n)) : dist p.2 q.2 ≤ 1 := by
  have h := completedRow_vertical_bound Subtype.val cantorTilt actualCenter actualWeight_nonneg
    summable_actualWeight (fun c ↦ abs_actualTilt_le (toInterval c)) (rowHeight n) hp hq
  rw [tsum_actualWeight] at h
  linarith

/-- Every vertical interval meets one of the actual completed rows. -/
theorem actual_vertical_dense (c : Horizontal) (a b : ℝ) (hab : a < b) :
    ∃ n t, t ∈ Ioo a b ∧ (c, t) ∈ band (actualLower n) (actualUpper n) := by
  have hq : DenseRange (fun n ↦ rowHeight n + cantorTilt c) :=
    (Homeomorph.addRight (cantorTilt c)).surjective.denseRange.comp rowHeight_dense
      (Homeomorph.addRight (cantorTilt c)).continuous
  apply completed_vertical_dense actualCenter actualWeight_nonneg summable_actualWeight
    (c : ℝ) (fun n ↦ rowHeight n + cantorTilt c) hq ?_ hab
  intro j hj
  have hc : centerFamily (Nat.unpair j) = c := Subtype.ext hj
  exact ⟨(Nat.unpair j).1, by simp [actualCenter, actualBase, cantorTilt, hc]⟩

end TopologyByExample.Conj5ThinSeed
