/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Twins
public import TopologyByExample.Spaces.PsiScale
public import TopologyByExample.Spaces.PsiCodes
import all TopologyByExample.Theorems.TinyBundle047
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Sharp cardinal criteria for the two middle gaps on branches

Gap three occurs with a pseudonormal punctured space in ZFC.
Complete normality is possible exactly when a large Q-set exists.
For the second gap a large λ′-set is needed, in addition to a
large Q-set if complete normality is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

/-- Exact existence criterion for the second gap with a pseudonormal
punctured space. -/
theorem pseudonormal_second_iff :
    (∃ X : Set Bits, PseudonormalSpace (branches X).Space ∧
      Space .two (branches X).compactum ∧ ¬Space .half (branches X).compactum) ↔
      ∃ T : Set Bits, LambdaPrime T ∧ boundingNumber ≤ #T := by
  constructor
  · rintro ⟨X, hp, h₂, hh⟩
    exact ⟨X, lambdaPrime_iff_pseudonormal_two.mpr ⟨hp, h₂⟩,
      le_of_not_gt fun h ↦ hh (one_half (one_of_small h))⟩
  rintro ⟨T, hl, ht⟩
  obtain ⟨X, -, -, -, -, hp, -, h₂, hh, -⟩ := twins hl ht ht
  exact ⟨X, hp, h₂, hh⟩

/-- Complete normality in the second gap is possible exactly with
the simultaneous existence of large Q-sets and large λ′-sets. The
sets on the right need not have been chosen to coincide. -/
theorem completelyNormal_second_iff :
    (∃ X : Set Bits, CompletelyNormalSpace (branches X).compactum ∧
      Space .two (branches X).compactum ∧ ¬Space .half (branches X).compactum) ↔
      (∃ T : Set Bits, LambdaPrime T ∧ boundingNumber ≤ #T) ∧
        ∃ Y : Set Bits, QSet Y ∧ boundingNumber ≤ #Y := by
  constructor
  · rintro ⟨X, hn, h₂, hh⟩
    have hq := completelyNormal_iff.mp hn
    have hc : boundingNumber ≤ #X := le_of_not_gt fun h ↦ hh (one_half (one_of_small h))
    exact ⟨⟨X, (two_iff (fun S _ ↦ hq S)).mp h₂, hc⟩, X, hq, hc⟩
  rintro ⟨⟨T, hl, ht⟩, Y, hq, hy⟩
  obtain ⟨X, Z, -, -, -, -, -, h₂, hh, -, -, hn⟩ := twins hl ht hy
  exact ⟨X, (hn hq).1, h₂, hh⟩

/-- In the third gap a large Q-set alone is enough for complete
normality. -/
theorem completelyNormal_third_iff :
    (∃ X : Set Bits, CompletelyNormalSpace (branches X).compactum ∧
      Space .three (branches X).compactum ∧ ¬Space .two (branches X).compactum) ↔
      ∃ T : Set Bits, QSet T ∧ boundingNumber ≤ #T := by
  constructor
  · rintro ⟨X, hn, -, h₂⟩
    exact ⟨X, completelyNormal_iff.mp hn,
      le_of_not_gt fun h ↦ h₂ (one_two (one_of_small h))⟩
  rintro ⟨T, hq, ht⟩
  obtain ⟨Y, -, h₃, h₂, -, hn⟩ := third_of_labels ht
  exact ⟨Y, hn hq, h₃, h₂⟩

/-- In ZFC the internal selection can hold while α₂ fails. The
compactum then lies in the third gap with a pseudonormal puncture. -/
theorem pseudonormal_third :
    ∃ X : Set Bits, #X = boundingNumber ∧ PseudonormalSpace (branches X).Space ∧
      SelectsDepartures X ∧ Space .three (branches X).compactum ∧
      ¬Space .two (branches X).compactum := by
  let s := PsiPartitions.Scale.exampleScale
  have hc := s.graphs.cardinality_codes.trans cardinal_boundingIndex
  obtain ⟨X, hx, h₃, h₂, hp, -⟩ := third_of_labels hc.ge
  have hn := hp (s.graphs.lambdaSet s.countablySeparated)
  exact ⟨X, hx, hn, selectsDepartures_of_lambda ((branches.pseudonormalSpace_iff _).mp hn),
    h₃, h₂⟩

/-- When 𝔟 is ℵ₁ a Hausdorff gap supplies the λ′ labels. -/
theorem large_lambdaPrime_of_boundingNumber_eq (h : boundingNumber = aleph 1) :
    ∃ T : Set Bits, LambdaPrime T ∧ boundingNumber ≤ #T := by
  obtain ⟨a, ha, -, hl⟩ := exists_lambdaPrime
  refine ⟨range a, fun C hc ↦ ?_, ?_⟩
  · obtain ⟨K, hk, hd, he⟩ := hl C hc
    refine ⟨K, hk, hd, ?_⟩
    rintro _ ⟨i, rfl⟩
    exact he i
  exact ((mk_range_eq a ha).trans (OrdinalCardinalities.omegaOne.trans h.symm)).ge

end TopologyByExample.Alpha.Branch
