/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Fold
public import TopologyByExample.Theorems.SequentialInverseLimit
public import Mathlib.Topology.Metrizable.Uniformity

/-!
# Inverse limits with arbitrary choices of the folds

The geometry will dictate a sequence of fold parameters. We keep the
limit and the obstruction to chainability independent of those choices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn SequentialInverseLimit

variable (a : ℕ → ℕ)

/-- Turn at stage `n` according to parameter `a n`. -/
def bonds (n : ℕ) : C(T, T) := ⟨fold (a n), continuous_fold _⟩

/-- The common model for all copies in the plane. -/
abbrev Model := Limit (X := fun _ ↦ T) (bonds a)

/-- A compatible metric on the model. -/
abbrev modelMetric : MetricSpace (Model a) := TopologicalSpace.metrizableSpaceMetric _

/-- Evaluation at the given stage. -/
abbrev proj (n : ℕ) : C(Model a, T) := projection (X := fun _ ↦ T) (bonds a) n

theorem surjective_proj (n : ℕ) : Surjective (proj a n) :=
  surjective_projection (X := fun _ ↦ T) (bonds a) (fun n ↦ fold_surjective (a n)) n

instance : Nontrivial (Model a) := (surjective_proj a 0).nontrivial

theorem fold_proj (n : ℕ) (x : Model a) :
    fold (a n) (proj a (n + 1) x) = proj a n x := x.property n

theorem proj_eq_of_le {i j : ℕ} (h : i ≤ j) {x y : Model a} (he : proj a j x = proj a j y) :
    proj a i x = proj a i y := by
  induction j, h using Nat.le_induction with
  | base => exact he
  | succ j _ ih => exact ih (by rw [← fold_proj a j x, ← fold_proj a j y, he])

end TopologyByExample.HoehnCopies
