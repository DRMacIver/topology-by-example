/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Layer007
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.Proper.Basic

/-!
# A partition principle on the first uncountable ordinal

For each countable ordinal `a`, let `x` be a table of triples `(b,n,m)` with `b < a`.
A partition can be chosen so that any labelling satisfying the tables across the
partition also admits a label at each of club many cuts satisfying the table on the
same side of the partition, with earlier labels unchanged. This is a combinatorial
form of the splitting argument of Larson and Tall, *Locally compact perfectly normal
spaces may all be paracompact*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TreeSplit

/-- The table for `a` only records triples on earlier indices and two labels. -/
def Table (w a x : ZFSet.{u}) : Prop :=
  ∀ z ∈ x, ∃ b ∈ a, ∃ n ∈ w, ∃ m ∈ w, z = ZFSet.pair b (ZFSet.pair n m)

/-- Each label works against the earlier labels on the opposite side of the partition. -/
def Across (w κ R A h : ZFSet.{u}) : Prop :=
  ∀ a x, ZFSet.pair a x ∈ R → a ∈ κ → ∀ n ∈ w, ZFSet.pair a n ∈ h →
    ∀ b ∈ a, ∀ m ∈ w, ZFSet.pair b m ∈ h →
      ¬ (a ∈ A ↔ b ∈ A) → ZFSet.pair b (ZFSet.pair n m) ∈ x

/-- A cut closed under an ordinal function. -/
def ClosedAt (κ f a : ZFSet.{u}) : Prop :=
  ∀ b ∈ a, ∀ c ∈ κ, ZFSet.pair b c ∈ f → c ∈ a

/-- Above a fixed bound, at cuts closed under two functions, the same-side
requirements can be met simultaneously with a single new label. -/
def Along (w κ R A h r f g : ZFSet.{u}) : Prop :=
  ∀ a x, ZFSet.pair a x ∈ R → a ∈ κ → Table w a x → r ∈ a → ClosedAt κ f a →
    ClosedAt κ g a → ∃ n ∈ w, ∀ b ∈ a, ∀ m ∈ w, ZFSet.pair b m ∈ h →
      (a ∈ A ↔ b ∈ A) → ZFSet.pair b (ZFSet.pair n m) ∈ x

/-- The partition principle, expressed entirely in terms of relations and functions. -/
def SplitAt (T : Set ZFSet.{u}) (w κ : ZFSet.{u}) : Prop :=
  ∀ R ∈ T, IsFunction R → ∃ A ∈ T, A ⊆ κ ∧
    ∀ h ∈ T, ZFSet.IsFunc κ w h → Across w κ R A h →
      ∃ r ∈ κ, ∃ f ∈ T, ∃ g ∈ T, ZFSet.IsFunc κ κ f ∧ ZFSet.IsFunc κ κ g ∧
        Along w κ R A h r f g

/-- The partition principle at the first uncountable ordinal in a transitive model. -/
def SplitIn (T : Set ZFSet.{u}) [TransitiveModel T] : Prop :=
  SplitAt T ZFSet.omega (aleph1In T)

open PureDelta0

private theorem triple_def (b n m x : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ρ b) (ZFSet.pair (ρ n) (ρ m)) ∈ ρ x) := by
  refine (bex_ran x ((isPair (n + 1) (m + 1) 0).and
    (pair_mem (b + 1) 0 (x + 1)))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, e, h⟩ ↦ e ▸ h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩

private theorem table_def (w a x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Table (ρ w) (ρ a) (ρ x)) := by
  have ht : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ρ 3 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0))) := by
    refine (bex_pair 3 ((eq 1 4).and (isPair 3 2 0))).of_iff fun ρ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨_, _, e, h, h'⟩ ↦ h ▸ h' ▸ e, fun e ↦ ⟨_, _, e, rfl, rfl⟩⟩
  exact ball x (bex (a + 1) (bex (w + 2) (bex (w + 3) ht)))

/-- The cross-partition condition is a bounded formula. -/
theorem across_def (w κ R A h : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Across (ρ w) (ρ κ) (ρ R) (ρ A) (ρ h)) :=
  ball_pair_mem R ((mem 1 (κ + 2)).imp (ball (w + 2) ((pair_mem 2 0 (h + 3)).imp
    (ball 2 (ball (w + 4) ((pair_mem 1 0 (h + 5)).imp
      (((mem 4 (A + 5)).iff (mem 1 (A + 5))).not.imp (triple_def 1 2 0 3))))))))

private theorem closed_def (κ f a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ClosedAt (ρ κ) (ρ f) (ρ a)) :=
  ball a (ball (κ + 1) ((pair_mem 1 0 (f + 2)).imp (mem 0 (a + 2))))

private theorem along_def (w κ R A h r f g : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      Along (ρ w) (ρ κ) (ρ R) (ρ A) (ρ h) (ρ r) (ρ f) (ρ g)) := by
  have ht := bex (w + 2) (ball 2 (ball (w + 4) ((pair_mem 1 0 (h + 5)).imp
    (((mem 4 (A + 5)).iff (mem 1 (A + 5))).imp (triple_def.{u} 1 2 0 3)))))
  exact ball_pair_mem R ((mem 1 (κ + 2)).imp ((table_def (w + 2) 1 0).imp
    ((mem (r + 2) 1).imp ((closed_def (κ + 2) (f + 2) 1).imp
      ((closed_def (κ + 2) (g + 2) 1).imp ht)))))

private theorem split_def (w κ : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ SplitAt T (ρ w) (ρ κ)) := by
  have hf := (isFunc (κ + 6) (κ + 6) 1).and ((isFunc (κ + 6) (κ + 6) 0).and
    (along_def.{u} (w + 6) (κ + 6) 5 4 3 2 1 0))
  have he := PureFormula.bex (κ + 3) (PureFormula.ex (PureFormula.ex hf.toPureFormula))
  have hh := PureFormula.all ((isFunc (κ + 3) (w + 3) 0).toPureFormula.imp
    ((across_def (w + 3) (κ + 3) 2 1 0).toPureFormula.imp he))
  exact PureFormula.all ((pureDelta0_isFunction 0).toPureFormula.imp
    (PureFormula.ex ((subset 0 (κ + 2)).toPureFormula.and hh)))

/-- A single closed sentence expresses the partition principle in all transitive models. -/
theorem exists_sentence : ∃ σ : ZFFormula, σ.IsSentence ∧
    ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], Satisfies T σ ↔ SplitIn T :=
  MillerSyntax.closed (E := fun T w κ _ _ _ _ ↦ SplitAt T w κ) (split_def 5 4)
    SplitIn (fun _ ↦ Iff.rfl)

end TopologyByExample.Forcing.TreeSplit
