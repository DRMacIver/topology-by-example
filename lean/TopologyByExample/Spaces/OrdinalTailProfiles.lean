/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailKernel
public import TopologyByExample.Spaces.OrdinalTailRealcompact
public import TopologyByExample.Spaces.OrdinalTailStability
public import TopologyByExample.Spaces.OrdinalTailTightness
public import TopologyByExample.Spaces.OrdinalTailSeparation
public import TopologyByExample.Spaces.OrdinalTailSecondWidth
public import TopologyByExample.Spaces.OrdinalTailGame
public import TopologyByExample.Spaces.OrdinalTailJumpMap
public import TopologyByExample.Spaces.OrdinalTailCellularity
public import TopologyByExample.Theorems.CountableSpread

/-!
# Cofinality and cardinal profiles for the ordinal-tail groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals CoverGames

variable {I : Type} [LinearOrder I] [WellFoundedLT I] [Uncountable I]

omit [WellFoundedLT I] [Uncountable I] in
theorem Short.limited (h : Short I) : ¬ Long I := fun hl ↦ hl.not_short h

omit [WellFoundedLT I] [Uncountable I] in
theorem middle_conditions (h : Middle I) : ¬ Short I ∧ ¬ Long I := h

theorem not_lindelof (h : ¬ Short I) : ¬ LindelofSpace (Space I) :=
  fun hw ↦ h ((covers I).1.mp hw)

theorem not_strategic (h : ¬ Short I) : ¬ Wins .point .fin .history (Space I) :=
  fun hw ↦ h (strategic_iff.mp hw)

theorem extent_short (h : Short I) :
    ∀ S : Set (Space I), ¬S.Countable → ∃ x, AccPt x (𝓟 S) :=
  (small (Or.inl h)).extent

theorem extent_long (h : Long I) :
    ∀ S : Set (Space I), ¬S.Countable → ∃ x, AccPt x (𝓟 S) :=
  (small (Or.inr h)).extent

theorem not_spread : ¬CountableSpread (Space I) := by
  intro h
  have he : Function.Injective (single (I := I)) := fun _ _ hh ↦
    addr_injective (singleton_injective (congrArg Row.val hh))
  have hc := CountableSpread.out _ (discrete_singles I)
  exact aleph0_lt_mk.not_ge ((active_card I).symm.trans_le
    ((mk_range_eq _ he).symm.trans_le hc.le_aleph0))

omit [WellFoundedLT I] in
theorem first_size (hi : #I = ℵ₁) : #(Space I) = ℵ₁ := (size I).trans hi

omit [WellFoundedLT I] in
theorem not_first_size (hi : #I = Order.succ ℵ₁) : ¬ #(Space I) = ℵ₁ :=
  (first_lt_second.trans_eq ((size I).trans hi).symm).ne'

theorem first_weight (hi : #I = ℵ₁) : WeightAtMostContinuum (Space I) :=
  small_weight (hi.trans_le aleph_one_le_continuum)

omit [Uncountable I] in
theorem not_complete_second (hi : #I = Order.succ ℵ₁) : ¬ CompletelyNormalSpace (Space I) :=
  not_complete (first_lt_second.trans_eq hi.symm)

end TopologyByExample.OrdinalTail
