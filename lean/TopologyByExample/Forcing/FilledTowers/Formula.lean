/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Formula
public import TopologyByExample.Forcing.FilledTowers.Normal
import all TopologyByExample.Forcing.TowerAutomorphisms.Formula

/-!
# The order of a tower forcing at some stages as a formula

The permutations of the earlier stages, the conditions of a stage and their order are described by
one first-order formula in a transitive model which contains the generic filter, the coding and the
set of normal conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel CanjarIteration Tower

section Formulas

variable (T : Set ZFSet.{u}) (G Q S E o W : ZFSet.{u})

/-- The code `a` is a condition, as a formula. -/
abbrev ActF (β a : ZFSet.{u}) : Prop :=
  ∃ k ∈ o, StemF o (StF T S β a) k ∧ ((∀ ζ ∈ T, ∀ ν ∈ T, ¬ PrF T E β a ζ ν) ∨
    ∃ α ∈ β, α ∈ W ∧ CutF (TowF T G Q S α) k ∧ ∀ ζ ∈ T, ∀ ν ∈ T, PrF T E β a ζ ν →
      FollowsF T G Q S o (TowF T G Q S α) k ζ ν)

/-- The order of a stage, as a formula. -/
abbrev RelF (β a b : ZFSet.{u}) : Prop :=
  ActF T G Q S E o W β b →
    (∃ k ∈ o, StemF o (StF T S β b) k ∧ (∀ i ∈ o, ∀ j ∈ o, StF T S β b i j → StF T S β a i j) ∧
      (∀ ζ ∈ T, ∀ ν ∈ T, PrF T E β b ζ ν → PrF T E β a ζ ν) ∧
      ∀ ζ ∈ T, ∀ ν ∈ T, PrF T E β b ζ ν → FollowsF T G Q S o (StF T S β a) k ζ ν) ∧
    (ActF T G Q S E o W β a ∨
      ((∀ i ∈ o, ∀ j ∈ o, ¬ StF T S β b i j) ∧ ∀ ζ ∈ T, ∀ ν ∈ T, ¬ PrF T E β b ζ ν))

end Formulas

/-- Prove that a formula built from variables and pairs is uniformly definable. -/
local macro "formula_terms" : tactic => `(tactic| repeat' first
  | with_reducible exact pure_isPair _ _ _
  | with_reducible exact pure_triple _ _ _ _
  | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
  | with_reducible exact (PureDelta0.mem _ _).toPureFormula
  | with_reducible exact (PureDelta0.subset _ _).toPureFormula
  | with_reducible exact pure_eq _ _
  | with_reducible refine pure_ex ?_
  | with_reducible refine pure_all ?_
  | with_reducible refine pure_bex _ ?_
  | with_reducible refine pure_ball _ ?_
  | with_reducible refine PureFormula.and ?_ ?_
  | with_reducible refine PureFormula.or ?_ ?_
  | with_reducible refine PureFormula.not ?_
  | with_reducible refine PureFormula.imp ?_ ?_)

/-- The order of a stage is given by one formula. -/
theorem relF_def : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦
    RelF T (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 0) (ρ 1)) := by
  formula_terms

/-- The statement that `R` is the order of the stage `β` on `O`, where `p` is made of `β` and the
parameters of the formula. -/
def OrderF (T : Set ZFSet.{u}) (R G O p : ZFSet.{u}) : Prop :=
  ∃ β ∈ T, ∃ S ∈ T, ∃ E ∈ T, ∃ Q ∈ T, ∃ o ∈ T, ∃ W ∈ T,
    ∃ x ∈ T, ∃ y ∈ T, ∃ z ∈ T, ∃ v ∈ T,
    (p = ZFSet.pair β x ∧ x = ZFSet.pair S y ∧ y = ZFSet.pair E z ∧ z = ZFSet.pair Q v ∧
      v = ZFSet.pair o W) ∧
    ∀ a ∈ O, ∀ b ∈ O, ZFSet.pair a b ∈ R ↔ RelF T G Q S E o W β a b

/-- The statement about the order is given by one formula. -/
theorem orderF_def : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦
    OrderF T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  refine pure_ex (pure_ex (pure_ex (pure_ex (pure_ex (pure_ex (pure_ex (pure_ex (pure_ex (pure_ex
    (PureFormula.and ?_ ?_))))))))))
  · formula_terms
  · refine pure_ball 12 (pure_ball 13 (PureFormula.iff ?_ ?_))
    · exact (PureDelta0.pair_mem 1 0 12).toPureFormula
    · exact (relF_def.reindex fun
        | 0 => 1 | 1 => 0 | 2 => 13 | 3 => 8 | 4 => 10 | 5 => 9 | 6 => 7 | 7 => 6 | _ => 11).of_iff
          fun _ _ _ _ ↦ Iff.rfl

end TopologyByExample.Forcing.MixedTower
