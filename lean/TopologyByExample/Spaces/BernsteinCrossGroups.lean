/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinCrossRecursion
public import TopologyByExample.Spaces.BernsteinGroupStudy

/-!
# An antichain of simultaneously splitting Bernstein groups

The splitting witness can be required to point out of a second
group. In fact the same witness works for all ordered pairs, even
when the two groups coincide.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.BernsteinCross

open CDHBernstein BernsteinGroup

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Each eligible relation points from the first set to the complement
of the second. -/
def SplitsAcross (X Y : Set V) : Prop :=
  let _ : NormedSpace ℚ V := NormedSpace.restrictScalars ℚ ℝ V
  ∀ R : Set (V × V), IsClosed R → Splittable R → ∃ p ∈ R, p.1 ∈ X ∧ p.2 ∉ Y

/-- A single witness splits the whole system. -/
def SplitsTogether (G : Index → AddSubgroup V) : Prop :=
  let _ : NormedSpace ℚ V := NormedSpace.restrictScalars ℚ ℝ V
  ∀ R : Set (V × V), IsClosed R → Splittable R → ∃ p ∈ R, ∀ i, p.1 ∈ G i ∧ p.2 ∉ G i

theorem SplitsTogether.across {G : Index → AddSubgroup V} (h : SplitsTogether G) (i j : Index) :
    SplitsAcross (G i : Set V) (G j : Set V) := by
  intro R hr hs
  obtain ⟨p, hp, ha⟩ := h R hr hs
  exact ⟨p, hp, (ha i).1, (ha j).2⟩

variable [CompleteSpace V] [SeparableSpace V]

/-- Splitting closed squares proves that each group is a Bernstein set. -/
theorem SplitsTogether.bernstein {G : Index → AddSubgroup V} (h : SplitsTogether G)
    (i : Index) : Bernstein (G i : Set V) := by
  let _ : NormedSpace ℚ V := NormedSpace.restrictScalars ℚ ℝ V
  intro U ho hU
  obtain ⟨p, hp, ha⟩ := h _ (ho.prod ho) (splittable_square (closed_card ho hU))
  exact ⟨⟨p.1, hp.1, (ha i).1⟩, ⟨p.2, hp.2, (ha i).2⟩⟩

variable (V) [Nontrivial V]

/-- In every nontrivial separable real Banach space there is such an
antichain of rational subspaces. -/
theorem exists_groups :
    ∃ G : Index → AddSubgroup V, SplitsTogether G ∧
      (∀ i, RationalClosed (G i : Set V)) ∧ ∀ i j, i ≠ j → ¬ G i ≤ G j := by
  let _ : NormedSpace ℚ V := NormedSpace.restrictScalars ℚ ℝ V
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  obtain ⟨H, hs, hn⟩ := subspaces V
  refine ⟨fun i ↦ (H i).toAddSubgroup, hs, ?_, hn⟩
  intro i q x hx
  rw [Rat.cast_smul_eq_qsmul ℝ]
  exact (H i).smul_mem q hx

end TopologyByExample.BernsteinCross
