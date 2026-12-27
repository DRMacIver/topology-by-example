/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Across
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Split
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import all TopologyByExample.OpenProblems.Resolved.TreeIncidence.Split

/-!
# A partition principle for sequence tails

This variant of the Larson–Tall splitting argument separates the two label types.
At a cut a we choose a natural number, but earlier choices are indices of open
sets in a base of size ℵ₁. We test only indices below a, so each table is countable.
The formula construction adapts the first-countable partition argument of TreeIncidence.Split
by Deklan Webster.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TailSplit

open TreeSplit (ClosedAt)
open PureDelta0

/-- A table at a tests earlier points and earlier base indices against natural numbers. -/
def Table (w a x : ZFSet.{u}) : Prop :=
  ∀ z ∈ x, ∃ b ∈ a, ∃ n ∈ w, ∃ m ∈ a, z = ZFSet.pair b (ZFSet.pair n m)

/-- One tail works against all tested earlier labels on the opposite side. -/
def Across (w κ R A h : ZFSet.{u}) : Prop :=
  ∀ a x, ZFSet.pair a x ∈ R → a ∈ κ → ∃ n ∈ w,
    ∀ b ∈ a, ∀ m ∈ a, ZFSet.pair b m ∈ h →
      ¬ (a ∈ A ↔ b ∈ A) → ZFSet.pair b (ZFSet.pair n m) ∈ x

/-- At cuts closed under two functions another tail works against the same side. -/
def Along (w κ R A h r f g : ZFSet.{u}) : Prop :=
  ∀ a x, ZFSet.pair a x ∈ R → a ∈ κ → Table w a x → r ∈ a → ClosedAt κ f a →
    ClosedAt κ g a → ∃ n ∈ w, ∀ b ∈ a, ∀ m ∈ a, ZFSet.pair b m ∈ h →
      (a ∈ A ↔ b ∈ A) → ZFSet.pair b (ZFSet.pair n m) ∈ x

/-- Combinatorial partition property for countable tables and ordinal labels. -/
def SplitAt (T : Set ZFSet.{u}) (w κ : ZFSet.{u}) : Prop :=
  ∀ R ∈ T, IsFunction R → ∃ A ∈ T, A ⊆ κ ∧
    ∀ h ∈ T, ZFSet.IsFunc κ κ h → Across w κ R A h →
      ∃ r ∈ κ, ∃ f ∈ T, ∃ g ∈ T, ZFSet.IsFunc κ κ f ∧ ZFSet.IsFunc κ κ g ∧
        Along w κ R A h r f g

/-- The principle at the first uncountable ordinal of a model. -/
def SplitIn (T : Set ZFSet.{u}) [TransitiveModel T] : Prop :=
  SplitAt T ZFSet.omega (aleph1In T)

private theorem table_def (w a x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Table (ρ w) (ρ a) (ρ x)) := by
  have ht : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ρ 3 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0))) := by
    refine (bex_pair 3 ((eq 1 4).and (isPair 3 2 0))).of_iff fun ρ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨_, _, e, h, h'⟩ ↦ h ▸ h' ▸ e, fun e ↦ ⟨_, _, e, rfl, rfl⟩⟩
  exact ball x (bex (a + 1) (bex (w + 2) (bex (a + 3) ht)))

/-- The opposite-side condition is bounded. -/
theorem across_def (w κ R A h : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Across (ρ w) (ρ κ) (ρ R) (ρ A) (ρ h)) :=
  ball_pair_mem R ((mem 1 (κ + 2)).imp (bex (w + 2)
    (ball 2 (ball 3 ((pair_mem 1 0 (h + 5)).imp
      (((mem 4 (A + 5)).iff (mem 1 (A + 5))).not.imp (TreeSplit.triple_def 1 2 0 3)))))))

private theorem along_def (w κ R A h r f g : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      Along (ρ w) (ρ κ) (ρ R) (ρ A) (ρ h) (ρ r) (ρ f) (ρ g)) := by
  have ht := bex (w + 2) (ball 2 (ball 3 ((pair_mem 1 0 (h + 5)).imp
    (((mem 4 (A + 5)).iff (mem 1 (A + 5))).imp (TreeSplit.triple_def.{u} 1 2 0 3)))))
  exact ball_pair_mem R ((mem 1 (κ + 2)).imp ((table_def (w + 2) 1 0).imp
    ((mem (r + 2) 1).imp ((TreeSplit.closed_def (κ + 2) (f + 2) 1).imp
      ((TreeSplit.closed_def (κ + 2) (g + 2) 1).imp ht)))))

private theorem split_def (w κ : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ SplitAt T (ρ w) (ρ κ)) := by
  have hf := (isFunc (κ + 6) (κ + 6) 1).and ((isFunc (κ + 6) (κ + 6) 0).and
    (along_def.{u} (w + 6) (κ + 6) 5 4 3 2 1 0))
  have he := PureFormula.bex (κ + 3) (PureFormula.ex (PureFormula.ex hf.toPureFormula))
  have hh := PureFormula.all ((isFunc (κ + 3) (κ + 3) 0).toPureFormula.imp
    ((across_def (w + 3) (κ + 3) 2 1 0).toPureFormula.imp he))
  exact PureFormula.all ((pureDelta0_isFunction 0).toPureFormula.imp
    (PureFormula.ex ((subset 0 (κ + 2)).toPureFormula.and hh)))

/-- A closed formula for the asymmetric partition principle. -/
theorem exists_sentence : ∃ σ : ZFFormula, σ.IsSentence ∧
    ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], Satisfies T σ ↔ SplitIn T :=
  MillerSyntax.closed (E := fun T w κ _ _ _ _ ↦ SplitAt T w κ) (split_def 5 4)
    SplitIn (fun _ ↦ Iff.rfl)

end TopologyByExample.Forcing.TailSplit
