/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Step

/-!
# The transfinite family of translations

The construction works on the existing increasing family of strips.
The step applies directly to the full history at each countable
ordinal, so no separate rule is needed at a limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface SpecialAronszajn

-- The topology on the labels comes from the chosen plan.
set_option linter.concreteInstances false
variable [t : TopologicalSpace Point] {e : Plan} (ht : t = e.space)

/-- Translation functions over all strips of a surface plan. -/
structure Atlas (e : Plan) where
  /-- Translation chosen when the strip is added. -/
  g : Stage → Point → ℝ
  ready : ∀ i, Ready e i (g i)
  change : ∀ j i, j < i → ContinuousOn (g i - g j) (e.row j).domain

include ht

/-- Construct the family of translations by recursion over the
countable ordinals. -/
theorem atlas : Nonempty (Atlas e) := by
  classical
  let d (i : Stage) (G : ∀ j : Stage, j < i → Point → ℝ) : Point → ℝ :=
    if h : History e i (fun j ↦ G j j.property) then (step ht h).choose else 0
  let g : Stage → Point → ℝ := wellFounded_lt.fix d
  have hs (i : Stage) :
      Ready e i (g i) ∧ ∀ j < i, ContinuousOn (g i - g j) (e.row j).domain := by
    induction i using (show WellFounded ((· < ·) : Stage → Stage → Prop) from
        wellFounded_lt).induction with
    | h i ih =>
      have h : History e i (fun j ↦ g j) :=
        ⟨fun j ↦ (ih j j.property).1, fun j k hj ↦ (ih k k.property).2 j hj⟩
      have he : g i = (step ht h).choose := by
        change wellFounded_lt.fix d i = _
        rw [WellFounded.fix_eq]
        exact dite_eq_left h
      rw [he]
      exact ⟨(step ht h).choose_spec.1, fun j hj ↦ (step ht h).choose_spec.2 ⟨j, hj⟩⟩
  exact ⟨⟨g, fun i ↦ (hs i).1, fun j i hj ↦ (hs i).2 j hj⟩⟩

namespace Atlas

variable (A : Atlas e)

/-- The line bundle with the chosen translations. -/
def bundle : Bundle Point Stage where
  U i := (e.row i).domain
  isOpen := e.isOpen_domain ht
  cover p := ⟨_, e.covers p⟩
  shift := A.g
  change i j := by
    rcases lt_trichotomy i j with hj | rfl | hi
    · rw [← neg_sub]
      exact (A.change _ _ hj).neg.mono inter_subset_left
    · rw [sub_self]
      exact continuousOn_const
    exact (A.change _ _ hi).mono inter_subset_right

end Atlas

end TopologyByExample.ChartDiagonal
