/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Decorated
public import TopologyByExample.Theorems.AlphaBranch.Cofinite
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Spaces.PsiDevelopment
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.DomainTheoryCore
import all TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Homeomorphic label sets producing different middle gaps

A λ′-set of size at least 𝔟 yields two homeomorphic λ-sets of
size exactly 𝔟. The first gives a compactum in the second gap,
the other in the third. If there also exists a Q-set of this size,
both compacta can be made completely normal.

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

/-- For branch compactifications complete normality amounts exactly
to the Q-set property of the labels. -/
theorem completelyNormal_iff :
    CompletelyNormalSpace (branches T).compactum ↔ QSet T := by
  rw [← branches.normalSpace_iff]
  constructor
  · intro h
    have : CompletelyNormalSpace (branches T).Space :=
      (OnePoint.isOpenEmbedding_coe (X := (branches T).Space)).isEmbedding.completelyNormalSpace
    infer_instance
  intro h
  have : T2Space (branches T).Space := (branches T).t2Space
  have : Develop.Developable (branches T).Space := (branches T).developable
  have : GDeltaSpace (branches T).Space := Develop.gDelta
  have : PerfectlyNormalSpace (branches T).Space := GDeltaSpace.perfectlyNormal
  exact completelyNormalSpace_onePoint

private theorem not_half {g : T → ℕ → ℕ} (hg : Continuous g)
    (hu : IsUnbounded (range g)) : ¬Space .half (branches T).compactum := by
  intro hh
  apply hu
  apply one_iff_borel.mp (half_iff_one.mp hh) g
  rw [← BorelSpace.measurable_eq (α := T), ← BorelSpace.measurable_eq (α := ℕ → ℕ)]
  exact hg.measurable

/-- From one large λ′-set and any auxiliary family of large enough
size, obtain homeomorphic label sets realizing the two middle gaps.
A Q-set auxiliary family makes both compacta completely normal. -/
theorem twins {Y : Set Bits} (hl : LambdaPrime T) (ht : boundingNumber ≤ #T)
    (hy : boundingNumber ≤ #Y) :
    ∃ X Z : Set Bits, #X = boundingNumber ∧ #Z = boundingNumber ∧ Nonempty (X ≃ₜ Z) ∧
      PseudonormalSpace (branches X).Space ∧ PseudonormalSpace (branches Z).Space ∧
      Space .two (branches X).compactum ∧ ¬Space .half (branches X).compactum ∧
      Space .three (branches Z).compactum ∧ ¬Space .two (branches Z).compactum ∧
      (QSet Y → CompletelyNormalSpace (branches X).compactum ∧
        CompletelyNormalSpace (branches Z).compactum) := by
  obtain ⟨X, hx, hp, -, hq, g, hg, hu⟩ := decorated_labels ht hy
  obtain ⟨Z, ⟨e⟩, hz⟩ := homeomorphic_failure hg hu
  obtain ⟨hn, h₂⟩ := lambdaPrime_iff_pseudonormal_two.mp (hp hl)
  have h' := lambda_of_injection (lambda_of_lambdaPrime (hp hl))
    e.symm.continuous e.symm.injective
  refine ⟨X, Z, hx, (mk_congr e.toEquiv).symm.trans hx, ⟨e⟩, hn,
    (branches.pseudonormalSpace_iff _).mpr h', h₂, not_half hg hu, (profile Z).2.2.2.2.2.2, hz,
    fun h ↦ ⟨completelyNormal_iff.mpr (hq h), completelyNormal_iff.mpr ?_⟩⟩
  exact qSet_of_injection (hq h) e.symm.continuous e.symm.injective

/-- For gap three any large supply of λ-set or Q-set labels suffices,
with no assumption about λ′-sets. -/
theorem third_of_labels (ht : boundingNumber ≤ #T) :
    ∃ Y : Set Bits, #Y = boundingNumber ∧ Space .three (branches Y).compactum ∧
      ¬Space .two (branches Y).compactum ∧
      (LambdaSet T → PseudonormalSpace (branches Y).Space) ∧
      (QSet T → CompletelyNormalSpace (branches Y).compactum) := by
  obtain ⟨X, hx, -, hl, hq, g, hg, hu⟩ := decorated_labels ht ht
  obtain ⟨Y, ⟨e⟩, hy⟩ := homeomorphic_failure hg hu
  exact ⟨Y, (mk_congr e.toEquiv).symm.trans hx, (profile Y).2.2.2.2.2.2, hy,
    fun h ↦ (branches.pseudonormalSpace_iff _).mpr
      (lambda_of_injection (hl h) e.symm.continuous e.symm.injective),
    fun h ↦ completelyNormal_iff.mpr
      (qSet_of_injection (hq h) e.symm.continuous e.symm.injective)⟩

end TopologyByExample.Alpha.Branch
