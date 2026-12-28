/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerMatching
public import TopologyByExample.Spaces.SplitPowerSeparation

/-!
# A family of split Cantor powers

Take the tail-saturated λ′-sets from the split compactum construction
in TbeOp0149. The square and cube witness different failures of
separation among compact countable dense homogeneous spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149

/-- An uncountable tail-saturated λ′-set of non-eventually-constant binary sequences. -/
structure SplitSet where
  /-- Bases to be doubled. -/
  Y : Set Cantor
  /-- Membership is invariant under replacing a finite prefix. -/
  saturated : TailSaturated Y
  /-- Each member has infinitely many zeros and infinitely many ones. -/
  oscillates : NoEventuallyConst Y
  /-- Closed sets detect the complement of any countable set on the split locus. -/
  lambda : LambdaPrime Y
  /-- The split locus is uncountable. -/
  uncountable : ¬Y.Countable

/-- A choice of a splitting set in ZFC. -/
noncomputable def canonical : SplitSet where
  Y := exists_good_set.choose
  saturated := exists_good_set.choose_spec.1
  oscillates := exists_good_set.choose_spec.2.1
  lambda := exists_good_set.choose_spec.2.2.1
  uncountable := exists_good_set.choose_spec.2.2.2

/-- The split Cantor compactum. -/
abbrev SplitSet.Point (A : SplitSet) := Space A.Y

theorem Three.two {I : Type} (h : Three I) : Two I := by
  obtain ⟨i, j, _, h, _⟩ := h
  exact ⟨i, j, h⟩

theorem two_fin : Two (Fin 2) := ⟨0, 1, by decide⟩

theorem three_fin : Three (Fin 3) := ⟨0, 1, 2, by decide, by decide, by decide⟩

theorem three_nat : Three ℕ := ⟨0, 1, 2, by decide, by decide, by decide⟩

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem separable [Countable I] : SeparableSpace (I → A.Point) := by
  have := separableSpace A.oscillates
  infer_instance

theorem power_cdh [Countable I] : CountableDenseHomogeneousSpace (I → A.Point) :=
  cdh A.saturated A.oscillates A.lambda I

theorem fails_perfect (h : Two I) : ¬PerfectlyNormalSpace (I → A.Point) :=
  not_perfect (not_metrizableSpace A.uncountable) h

theorem fails_complete (h : Three I) : ¬CompletelyNormalSpace (I → A.Point) :=
  not_complete (not_metrizableSpace A.uncountable) h

end SplitSet

end TopologyByExample.SplitPower
