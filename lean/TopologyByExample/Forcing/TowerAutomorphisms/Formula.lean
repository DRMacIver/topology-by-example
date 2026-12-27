/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.TowerAutomorphisms.Normal

/-!
# The order of a tower forcing as a formula

The permutations of the earlier stages, the conditions of a stage and their order are described by
one first-order formula in a transitive model which contains the generic filter, the coding and the
set of normal conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel CanjarIteration

section Formulas

variable (T : Set ZFSet.{u}) (G Q S E o : ZFSet.{u})

/-- The stem with code `a` at stage `β`, as a formula. -/
abbrev StF (β a i j : ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.pair i j ∧ ZFSet.pair β (ZFSet.pair a w) ∈ S

/-- The promises with code `a` at stage `β`, as a formula. -/
abbrev PrF (β a ζ ν : ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.pair ζ ν ∧ ZFSet.pair β (ZFSet.pair a w) ∈ E

/-- The permutation of stage `ζ`, as a formula. -/
abbrev TowF (ζ i j : ZFSet.{u}) : Prop :=
  ∃ p ∈ G, p ∈ Q ∧ ∃ a ∈ T, ZFSet.pair ζ a ∈ p ∧ StF T S ζ a i j

/-- The number `k` is a cut of `f`, as a formula. -/
abbrev CutF (f : ZFSet.{u} → ZFSet.{u} → Prop) (k : ZFSet.{u}) : Prop := ∀ i ∈ k, ∃ j ∈ k, f i j

/-- The relation `f` follows the permutation of stage `ζ` on the set named by `ν`. -/
abbrev FollowsF (f : ZFSet.{u} → ZFSet.{u} → Prop) (k ζ ν : ZFSet.{u}) : Prop :=
  (∀ m ∈ o, k ⊆ m → CutF f m → CutF (TowF T G Q S ζ) m) ∧
    ∀ i ∈ o, k ⊆ i → ∀ x ∈ o, ∀ j ∈ o, f i x → TowF T G Q S ζ j x →
      (((∃ t ∈ G, ZFSet.pair i t ∈ ν) → ∃ t ∈ G, ZFSet.pair j t ∈ ν) ∧
        ((∃ t ∈ G, ZFSet.pair j t ∈ ν) → ∃ t ∈ G, ZFSet.pair i t ∈ ν))

/-- The relation `f` is a stem of height `k`, as a formula. -/
abbrev StemF (f : ZFSet.{u} → ZFSet.{u} → Prop) (k : ZFSet.{u}) : Prop :=
  (∀ i ∈ o, ∀ j ∈ o, f i j → i ∈ k ∧ j ∈ k) ∧ CutF f k ∧
    (∀ i ∈ o, ∀ j ∈ o, ∀ j' ∈ o, f i j → f i j' → j = j') ∧
    ∀ i ∈ o, ∀ i' ∈ o, ∀ j ∈ o, f i j → f i' j → i = i'

/-- The code `a` is a condition, as a formula. -/
abbrev ActF (β a : ZFSet.{u}) : Prop :=
  ∃ k ∈ o, StemF o (StF T S β a) k ∧ ((∀ ζ ∈ T, ∀ ν ∈ T, ¬ PrF T E β a ζ ν) ∨
    ∃ α ∈ β, CutF (TowF T G Q S α) k ∧ ∀ ζ ∈ T, ∀ ν ∈ T, PrF T E β a ζ ν →
      FollowsF T G Q S o (TowF T G Q S α) k ζ ν)

/-- The order of a stage, as a formula. -/
abbrev RelF (β a b : ZFSet.{u}) : Prop :=
  ActF T G Q S E o β b →
    (∃ k ∈ o, StemF o (StF T S β b) k ∧ (∀ i ∈ o, ∀ j ∈ o, StF T S β b i j → StF T S β a i j) ∧
      (∀ ζ ∈ T, ∀ ν ∈ T, PrF T E β b ζ ν → PrF T E β a ζ ν) ∧
      ∀ ζ ∈ T, ∀ ν ∈ T, PrF T E β b ζ ν → FollowsF T G Q S o (StF T S β a) k ζ ν) ∧
    (ActF T G Q S E o β a ∨
      ((∀ i ∈ o, ∀ j ∈ o, ¬ StF T S β b i j) ∧ ∀ ζ ∈ T, ∀ ν ∈ T, ¬ PrF T E β b ζ ν))

end Formulas

theorem pure_isPair (i j k : ℕ) :
    PureFormula (fun (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦ ρ i = ZFSet.pair (ρ j) (ρ k)) :=
  (PureDelta0.isPair j k i).toPureFormula

theorem pure_eq (i j : ℕ) :
    PureFormula (fun (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦ ρ i = ρ j) :=
  (PureDelta0.eq i j).toPureFormula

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

/-- The statement that the permutation of the stage `α` keeps the promises in `L`. -/
theorem keepsF_def : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦
    CutF (TowF T (ρ 1) (ρ 2) (ρ 3) (ρ 0)) (ρ 6) ∧ ∀ ζ ∈ T, ∀ ν ∈ T, ZFSet.pair ζ ν ∈ ρ 5 →
      FollowsF T (ρ 1) (ρ 2) (ρ 3) (ρ 4) (TowF T (ρ 1) (ρ 2) (ρ 3) (ρ 0)) (ρ 6) ζ ν) := by
  formula_terms

/-- The order of a stage is given by one formula. -/
theorem relF_def : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦
    RelF T (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 0) (ρ 1)) := by
  formula_terms

/-- The statement that `R` is the order of the stage `β` on `O`, where `p` is made of `β` and the
parameters of the formula. -/
def OrderF (T : Set ZFSet.{u}) (R G O p : ZFSet.{u}) : Prop :=
  ∃ β ∈ T, ∃ S ∈ T, ∃ E ∈ T, ∃ Q ∈ T, ∃ o ∈ T, ∃ x ∈ T, ∃ y ∈ T, ∃ z ∈ T,
    (p = ZFSet.pair β x ∧ x = ZFSet.pair S y ∧ y = ZFSet.pair E z ∧ z = ZFSet.pair Q o) ∧
    ∀ a ∈ O, ∀ b ∈ O, ZFSet.pair a b ∈ R ↔ RelF T G Q S E o β a b

/-- The statement about the order is given by one formula. -/
theorem orderF_def : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦
    OrderF T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  refine pure_ex (pure_ex (pure_ex (pure_ex (pure_ex (pure_ex (pure_ex (pure_ex
    (PureFormula.and ?_ ?_))))))))
  · formula_terms
  · refine pure_ball 10 (pure_ball 11 (PureFormula.iff ?_ ?_))
    · exact (PureDelta0.pair_mem 1 0 10).toPureFormula
    · exact (relF_def.reindex fun
        | 0 => 1 | 1 => 0 | 2 => 11 | 3 => 6 | 4 => 8 | 5 => 7 | 6 => 5 | _ => 9).of_iff
          fun _ _ _ _ ↦ Iff.rfl

end TopologyByExample.Forcing.Tower
