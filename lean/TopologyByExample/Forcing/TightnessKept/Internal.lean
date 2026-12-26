/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.TightnessKept.InseparableSteps
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.InternalForms.Codes

/-!
# Inseparable steps of towers in a transitive model

We state for a transitive model of ZFC that every increasing `ω₁`-tower has inseparable steps, we
express this by a closed sentence of set theory, and we show that in the universe of all sets the
statement has its usual meaning. Sequences of sets of natural numbers are given by sets of pairs:
the number `n` belongs to the set at `α` if `(α, n)` belongs to the set of pairs.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The sets `A α`, where `α ∈ o`, are infinite and strictly increasing modulo finite sets. -/
@[expose] def IsIncreasingTowerOn (o A : ZFSet.{u}) : Prop :=
  (∀ α ∈ o, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ZFSet.pair α n ∈ A) ∧
    ∀ β ∈ o, ∀ α ∈ β,
      (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair α n ∈ A → ZFSet.pair β n ∈ A) ∧
      ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ZFSet.pair β n ∈ A ∧ ZFSet.pair α n ∉ A

/-- The set `Y α` is almost contained in `W`. -/
@[expose] def AlmostIn (Y α W : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair α n ∈ Y → n ∈ W

/-- The set `Y α` is almost disjoint from `W`. -/
@[expose] def AlmostOut (Y α W : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair α n ∈ Y → n ∉ W

/-- No set in `N` almost contains `Y α` for unboundedly many `α ∈ o` and is almost disjoint from
`Y α` for unboundedly many `α ∈ o`. -/
@[expose] def Inseparable (N : Set ZFSet.{u}) (o Y : ZFSet.{u}) : Prop :=
  ∀ W ∈ N, (∃ β ∈ o, ∀ α ∈ o, AlmostIn Y α W → α ∈ β) ∨
    ∃ β ∈ o, ∀ α ∈ o, AlmostOut Y α W → α ∈ β

/-- The set `Y α` is the step of the tower `A` from `α` to `g α`, and `α < g α`. -/
@[expose] def IsStepsOf (o A g Y : ZFSet.{u}) : Prop :=
  ∀ α ∈ o, ∀ β ∈ o, ZFSet.pair α β ∈ g → α ∈ β ∧
    ∀ n ∈ ZFSet.omega, ZFSet.pair α n ∈ Y ↔ ZFSet.pair β n ∈ A ∧ ZFSet.pair α n ∉ A

/-- In the model `M` every increasing `ω₁`-tower has inseparable steps. -/
@[expose] def InseparableStepsIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ A ∈ M, IsIncreasingTowerOn (aleph1In M) A →
    ∃ g ∈ M, ZFSet.IsFunc (aleph1In M) (aleph1In M) g ∧ ∃ Y ∈ M,
      IsStepsOf (aleph1In M) A g Y ∧ Inseparable M (aleph1In M) Y

section Syntax

open PureDelta0

private def TowerAt (w o A : ZFSet.{u}) : Prop :=
  (∀ α ∈ o, ∀ k ∈ w, ∃ n ∈ w, k ∈ n ∧ ZFSet.pair α n ∈ A) ∧
    ∀ β ∈ o, ∀ α ∈ β,
      (∃ k ∈ w, ∀ n ∈ w, k ∈ n → ZFSet.pair α n ∈ A → ZFSet.pair β n ∈ A) ∧
      ∀ k ∈ w, ∃ n ∈ w, k ∈ n ∧ ZFSet.pair β n ∈ A ∧ ZFSet.pair α n ∉ A

private theorem towerAt_def (w o A : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ TowerAt (ρ w) (ρ o) (ρ A)) :=
  (ball o (ball (w + 1) (bex (w + 2) ((mem 1 0).and (pair_mem 2 0 (A + 3)))))).and
    (ball o (ball 0 ((bex (w + 2) (ball (w + 3) ((mem 1 0).imp ((pair_mem 2 0 (A + 4)).imp
      (pair_mem 3 0 (A + 4)))))).and (ball (w + 2) (bex (w + 3) ((mem 1 0).and
        ((pair_mem 3 0 (A + 4)).and (pair_mem 2 0 (A + 4)).not)))))))

private def InsepAt (T : Set ZFSet.{u}) (w o Y : ZFSet.{u}) : Prop :=
  ∀ W ∈ T, (∃ β ∈ o, ∀ α ∈ o,
      (∃ k ∈ w, ∀ n ∈ w, k ∈ n → ZFSet.pair α n ∈ Y → n ∈ W) → α ∈ β) ∨
    ∃ β ∈ o, ∀ α ∈ o, (∃ k ∈ w, ∀ n ∈ w, k ∈ n → ZFSet.pair α n ∈ Y → n ∉ W) → α ∈ β

private theorem insepAt_def (w o Y : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ InsepAt T (ρ w) (ρ o) (ρ Y)) :=
  .all ((bex (o + 1) (ball (o + 2) ((bex (w + 3) (ball (w + 4) ((mem 1 0).imp
      ((pair_mem 2 0 (Y + 5)).imp (mem 0 4))))).imp (mem 0 1)))).or
    (bex (o + 1) (ball (o + 2) ((bex (w + 3) (ball (w + 4) ((mem 1 0).imp
      ((pair_mem 2 0 (Y + 5)).imp (mem 0 4).not)))).imp (mem 0 1))))).toPureFormula

private def StepsAt (w o A g Y : ZFSet.{u}) : Prop :=
  ∀ α ∈ o, ∀ β ∈ o, ZFSet.pair α β ∈ g → α ∈ β ∧
    ∀ n ∈ w, ZFSet.pair α n ∈ Y ↔ ZFSet.pair β n ∈ A ∧ ZFSet.pair α n ∉ A

private theorem stepsAt_def (w o A g Y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ StepsAt (ρ w) (ρ o) (ρ A) (ρ g) (ρ Y)) :=
  ball o (ball (o + 1) ((pair_mem 1 0 (g + 2)).imp ((mem 1 0).and (ball (w + 2)
    ((pair_mem 2 0 (Y + 3)).iff ((pair_mem 1 0 (A + 3)).and (pair_mem 2 0 (A + 3)).not))))))

private def Statement (T : Set ZFSet.{u}) (_ o _ w : ZFSet.{u}) : Prop :=
  ∀ A ∈ T, TowerAt w o A → ∃ g ∈ T, ZFSet.IsFunc o o g ∧ ∃ Y ∈ T, StepsAt w o A g Y ∧
    InsepAt T w o Y

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Statement T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .all ((towerAt_def 4 2 0).toPureFormula.imp (.ex ((isFunc 3 3 0).toPureFormula.and
    (.ex ((stepsAt_def 6 4 2 1 0).toPureFormula.and (insepAt_def 6 4 0))))))

/-- A closed sentence says in every transitive model that increasing `ω₁`-towers have inseparable
steps. -/
theorem InseparableStepsIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ InseparableStepsIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 statement_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open Set Cardinal UniverseCode CompactHausdorff OrdinalCombinatorics

private noncomputable abbrev W : UniverseCode OmegaOne (aleph1In (univ : Set ZFSet.{0})) :=
  UniverseCode.ord aleph1In_univ

private noncomputable abbrev V := (univ : Set ZFSet.{0})

private theorem almost_iff {P Q : ZFSet.{0} → Prop} :
    (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → P n → Q n) ↔
      ({n : ℕ | P (nat.enc n)} \ {n | Q (nat.enc n)}).Finite := by
  refine nat.ex_iff.trans (Iff.trans ?_
    (exists_forall_lt_iff (P := fun n ↦ P (nat.enc n) ∧ ¬ Q (nat.enc n))))
  refine exists_congr fun k ↦ nat.all_iff.trans (forall_congr' fun n ↦ imp_congr nat_mem_nat ?_)
  rw [not_and_not_right]

private theorem often_iff {P : ZFSet.{0} → Prop} :
    (∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ P n) ↔ {n : ℕ | P (nat.enc n)}.Infinite :=
  Iff.trans (nat.all_iff.trans (forall_congr' fun _ ↦ nat.ex_iff.trans (exists_congr fun _ ↦
    and_congr_left' nat_mem_nat))) forall_exists_lt_iff

private theorem tower_iff {A : ZFSet.{0}} :
    IsIncreasingTowerOn (aleph1In V) A ↔ IsIncreasingOmega1Tower (W.rel nat A) :=
  and_congr (W.all_iff.trans (forall_congr' fun _ ↦ often_iff))
    (((W.all_iff.trans (forall_congr' fun _ ↦ all_mem_ord.trans (forall₂_congr fun _ _ ↦
      and_congr almost_iff often_iff)))).trans forall_comm)

private theorem countable_iff_bounded {P : ZFSet.{0} → Prop} :
    (∃ β ∈ aleph1In V, ∀ α ∈ aleph1In V, P α → α ∈ β) ↔ {α | P (W.enc α)}.Countable := by
  refine W.ex_iff.trans ((exists_congr fun β ↦ W.all_iff.trans (forall_congr' fun α ↦
    imp_congr_right fun _ ↦ ord_mem_ord)).trans ⟨?_, fun h ↦ ?_⟩)
  · rintro ⟨β, hβ⟩
    exact (OmegaOne.countable_Iio β).mono fun α hα ↦ hβ α hα
  · obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable h
    exact ⟨(Order.succ β : OmegaOne), fun α hα ↦
      Order.lt_succ_of_le (α := OmegaOne) (hβ (a := α) hα)⟩

private theorem inseparable_iff {Y : ZFSet.{0}} : Inseparable V (aleph1In V) Y ↔
    ∀ S : Set ℕ, {α | (W.rel nat Y α \ S).Finite}.Countable ∨
      {α | (W.rel nat Y α ∩ S).Finite}.Countable := by
  refine nat.all_preim_iff fun S ↦ or_congr ?_ ?_
  · refine countable_iff_bounded.trans (iff_of_eq (congrArg Set.Countable (Set.ext fun α ↦ ?_)))
    exact almost_iff
  · refine countable_iff_bounded.trans (iff_of_eq (congrArg Set.Countable (Set.ext fun α ↦ ?_)))
    refine almost_iff.trans (iff_of_eq (congrArg Set.Finite (Set.ext fun n ↦ ?_)))
    exact and_congr_right fun _ ↦ not_not

/-- In the universe of all sets the internal statement says that increasing `ω₁`-towers have
inseparable steps. -/
theorem InseparableStepsIn.univ_iff :
    InseparableStepsIn (Set.univ : Set ZFSet.{0}) ↔ InseparableSteps := by
  have hs {A Y : ZFSet.{0}} {g : OmegaOne → OmegaOne} :
      IsStepsOf (aleph1In V) A (W.graph W g) Y ↔
        ∀ α, α < g α ∧ W.rel nat Y α = W.rel nat A (g α) \ W.rel nat A α := by
    have h (α : OmegaOne) : (∀ n ∈ ZFSet.omega, ZFSet.pair (W.enc α) n ∈ Y ↔
        ZFSet.pair (W.enc (g α)) n ∈ A ∧ ZFSet.pair (W.enc α) n ∉ A) ↔
          W.rel nat Y α = W.rel nat A (g α) \ W.rel nat A α :=
      Iff.trans nat.all_iff ⟨fun H ↦ Set.ext H, fun H ↦ Set.ext_iff.mp H⟩
    refine W.all_iff.trans (forall_congr' fun α ↦ W.all_iff.trans ⟨fun H ↦ ?_, fun H β hβ ↦ ?_⟩)
    · have := H (g α) ((W.pair_mem_graph W).mpr rfl)
      exact ⟨ord_mem_ord.mp this.1, (h α).mp this.2⟩
    · obtain rfl := (W.pair_mem_graph W).mp hβ
      exact ⟨ord_mem_ord.mpr H.1, (h α).mpr H.2⟩
  refine W.all_rel_iff nat fun A ↦ imp_congr tower_iff ((W.ex_graph_iff W).trans
    (exists_congr fun g ↦ ?_))
  constructor
  · rintro ⟨Y, -, hY, h⟩
    have hY := hs.mp hY
    refine ⟨fun α ↦ (hY α).1, fun S ↦ ?_⟩
    simpa only [(hY _).2] using inseparable_iff.mp h S
  · rintro ⟨hg, h⟩
    obtain ⟨Y, hY, he⟩ := (W.ex_rel_iff nat (P := fun Y ↦ W.rel nat Y = fun α ↦
      W.rel nat A (g α) \ W.rel nat A α) (Q := fun B ↦ B = fun α ↦
        W.rel nat A (g α) \ W.rel nat A α) fun _ ↦ Iff.rfl).mpr ⟨_, rfl⟩
    refine ⟨Y, hY, hs.mpr fun α ↦ ⟨hg α, congrFun he α⟩, inseparable_iff.mpr fun S ↦ ?_⟩
    simpa only [he] using h S

end Universe

end TopologyByExample.Forcing
