/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Constructible.Condensation

/-!
# Sentences about sets indexed by points and numbers

The combinatorial properties of the conditions and of the generic sets are written as formulas of
set theory. The sets are coded by triples of elements of an ordinal `κ`, and the relation between
conditions and sets by quadruples.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

open Forcing

/-! ### Coded relations -/

/-- The coded relation `R r ζ α`. -/
def In₃ (R r ζ α : ZFSet.{0}) : Prop := ZFSet.pair r (ZFSet.pair ζ α) ∈ R

/-- The coded relation `T p α n x`. -/
def In₄ (T p α n x : ZFSet.{0}) : Prop := ZFSet.pair (ZFSet.pair (ZFSet.pair p α) n) x ∈ T

/-- The coded relation `x ∈ H α n`. -/
def InH (H α n x : ZFSet.{0}) : Prop := ZFSet.pair (ZFSet.pair α n) x ∈ H

/-- The relation `e` between elements of `w` and of `κ` is single-valued. -/
def Single (w κ e : ZFSet.{0}) : Prop :=
  ∀ j ∈ w, ∀ a ∈ κ, ∀ b ∈ κ, ZFSet.pair j a ∈ e → ZFSet.pair j b ∈ e → a = b

/-- The relation `R` of the ground model is closed under extension of the condition. -/
def Closed (M : Set ZFSet.{0}) (P L R : ZFSet.{0}) : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair q p ∈ L → ∀ x ∈ M, ZFSet.pair p x ∈ R → ZFSet.pair q x ∈ R

/-- The point `x` lies in a set of the sequence `e`, by the condition `r`. -/
def Cov (z k α T e r x : ZFSet.{0}) : Prop :=
  ∃ j ∈ k, ∃ a ∈ α, ZFSet.pair j a ∈ e ∧ In₄ T r a z x

/-- The point `x` lies in a set of the sequence `e`. -/
def CovH (z k α H e x : ZFSet.{0}) : Prop :=
  ∃ j ∈ k, ∃ a ∈ α, ZFSet.pair j a ∈ e ∧ InH H a z x

/-! ### Properties of the conditions -/

/-- The set `κ` is an ordinal without a largest element. -/
def IsTop (κ : ZFSet.{0}) : Prop := κ.IsOrdinal ∧ ∀ α ∈ κ, ∃ β ∈ κ, α ∈ β

/-- The relation `L` is a preorder on `P` with a weakest element. -/
def IsPoset (P L : ZFSet.{0}) : Prop :=
  (∀ t ∈ L, ∃ q ∈ P, ∃ p ∈ P, t = ZFSet.pair q p) ∧ (∀ p ∈ P, ZFSet.pair p p ∈ L) ∧
    (∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, ZFSet.pair p q ∈ L → ZFSet.pair q r ∈ L → ZFSet.pair p r ∈ L) ∧
      ∃ o ∈ P, ∀ p ∈ P, ZFSet.pair p o ∈ L

/-- Extensions keep the points of the sets. -/
def IsMono (w κ P L T : ZFSet.{0}) : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair q p ∈ L → ∀ α ∈ κ, ∀ n ∈ w, ∀ x ∈ κ, In₄ T p α n x → In₄ T q α n x

/-- The sets of a point lie below the point and in the first set. -/
def IsLow (z w κ P T : ZFSet.{0}) : Prop :=
  ∀ p ∈ P, ∀ α ∈ κ, ∀ n ∈ w, ∀ x ∈ κ, In₄ T p α n x → (x = α ∨ x ∈ α) ∧ In₄ T p α z x

/-- A point belongs to its sets. -/
def IsSelf (w κ P L T : ZFSet.{0}) : Prop :=
  ∀ p ∈ P, ∀ α ∈ κ, ∀ n ∈ w, ∃ q ∈ P, ZFSet.pair q p ∈ L ∧ In₄ T q α n α

/-- The condition `q` finds the finitely many sets that separate `α` and `β`. -/
def FinAt (M : Set ZFSet.{0}) (z w κ P L T β α n q : ZFSet.{0}) : Prop :=
  ∃ k ∈ w, ∃ e ∈ M, Single w κ e ∧
    ((In₄ T q β n α ∧ ∀ r ∈ P, ∀ x ∈ κ, ZFSet.pair r q ∈ L → In₄ T r α z x →
        ∃ s ∈ P, ZFSet.pair s r ∈ L ∧ (In₄ T s β n x ∨ Cov z k α T e s x)) ∨
      ((∀ r ∈ P, ZFSet.pair r q ∈ L → ¬In₄ T r β n α) ∧
        ∀ r ∈ P, ∀ x ∈ κ, ZFSet.pair r q ∈ L → In₄ T r α z x → In₄ T r β n x →
          ∃ s ∈ P, ZFSet.pair s r ∈ L ∧ Cov z k α T e s x))

/-- The coded form of the property `IsFrame.fin`. -/
def IsFin (M : Set ZFSet.{0}) (z w κ P L T : ZFSet.{0}) : Prop :=
  ∀ p ∈ P, ∀ β ∈ κ, ∀ α ∈ β, ∀ n ∈ w, ∃ q ∈ P, ZFSet.pair q p ∈ L ∧ FinAt M z w κ P L T β α n q

/-- The condition `s` decides why `γ` is separated from `α`. -/
def Cut (z w P L T α R e γ s : ZFSet.{0}) : Prop :=
  Cov z w α T e s γ ∨ (∀ t ∈ P, ZFSet.pair t s ∈ L → ¬In₄ T t α z γ) ∨
    (∃ n ∈ w, ZFSet.pair s n ∈ R ∧ ∀ t ∈ P, ZFSet.pair t s ∈ L → ¬In₄ T t α n γ) ∨
      ∃ n ∈ w, (∀ t ∈ P, ZFSet.pair t s ∈ L → ZFSet.pair t n ∉ R) ∧ In₄ T s α n γ

/-- The condition `q` finds the countably many sets for the set `R` of numbers. -/
def BaseAt (M : Set ZFSet.{0}) (z w κ P L T α R q : ZFSet.{0}) : Prop :=
  ∃ e ∈ M, Single w κ e ∧ ∀ r ∈ P, ∀ γ ∈ α, ZFSet.pair r q ∈ L →
    ∃ s ∈ P, ZFSet.pair s r ∈ L ∧ Cut z w P L T α R e γ s

/-- The coded form of the property `IsFrame.base`. -/
def IsBase (M : Set ZFSet.{0}) (z w κ P L T : ZFSet.{0}) : Prop :=
  ∀ p ∈ P, ∀ α ∈ κ, ∀ R ∈ M, ∃ q ∈ P, ZFSet.pair q p ∈ L ∧ BaseAt M z w κ P L T α R q

/-- The condition `s` finds a term of the sequence after `ζ` in the set of `β`. -/
def Late (z κ T ι R β ζ s : ZFSet.{0}) : Prop :=
  ∃ ξ ∈ ι, ξ ∉ ζ ∧ ∃ α ∈ κ, In₃ R s ξ α ∧ In₄ T s β z α

/-- The condition `q` finds a set with unboundedly many terms of the sequence `R`. -/
def UnbAt (z κ P L T ι R q : ZFSet.{0}) : Prop :=
  (∃ β ∈ κ, ∀ r ∈ P, ∀ ζ ∈ ι, ZFSet.pair r q ∈ L →
      ∃ s ∈ P, ZFSet.pair s r ∈ L ∧ Late z κ T ι R β ζ s) ∨
    ∃ ζ ∈ ι, ∀ ξ ∈ ι, ξ ∉ ζ → ∀ r ∈ P, ∀ α ∈ κ, ZFSet.pair r q ∈ L → ¬In₃ R r ξ α

/-- The coded form of the property `IsFrame.unb`. -/
def IsUnb (M : Set ZFSet.{0}) (z κ P L T : ZFSet.{0}) : Prop :=
  ∀ ι ∈ κ, ∀ R ∈ M, Closed M P L R →
    ∀ p ∈ P, ∃ q ∈ P, ZFSet.pair q p ∈ L ∧ UnbAt z κ P L T ι R q

/-- The condition `q` finds an element of `ι` that is not in the range of the sequence `R`. -/
def UncAt (w κ P L ι R q : ZFSet.{0}) : Prop :=
  (∃ n ∈ w, ∃ y ∈ κ, ∃ x ∈ κ, y ≠ x ∧ In₃ R q n y ∧ In₃ R q n x) ∨
    ∃ y ∈ ι, ∀ n ∈ w, ∀ r ∈ P, ZFSet.pair r q ∈ L → ¬In₃ R r n y

/-- The coded form of the property `IsFrame.unc`. -/
def IsUnc (M : Set ZFSet.{0}) (w κ P L : ZFSet.{0}) : Prop :=
  ∃ ι ∈ κ, ∀ R ∈ M, Closed M P L R →
    ∀ p ∈ P, ∃ q ∈ P, ZFSet.pair q p ∈ L ∧ UncAt w κ P L ι R q

/-- The conditions `P` with the order `L` approximate sets of points from `κ`. -/
def FrameIn (M : Set ZFSet.{0}) (z w κ P L T : ZFSet.{0}) : Prop :=
  IsTop κ ∧ IsPoset P L ∧ IsMono w κ P L T ∧ IsLow z w κ P T ∧ IsSelf w κ P L T ∧
    IsFin M z w κ P L T ∧ IsBase M z w κ P L T ∧ IsUnb M z κ P L T ∧ IsUnc M w κ P L

/-- There are conditions that approximate the sets of a space. -/
def HasFrame (M : Set ZFSet.{0}) : Prop :=
  ∃ z ∈ M, z = ∅ ∧ ∃ w ∈ M, w = ZFSet.omega ∧
    ∃ κ ∈ M, ∃ P ∈ M, ∃ L ∈ M, ∃ T ∈ M, FrameIn M z w κ P L T

/-! ### Properties of the sets -/

/-- Some element of `κ` is not countable. -/
def UncH (M : Set ZFSet.{0}) (w κ : ZFSet.{0}) : Prop :=
  ∃ ι ∈ κ, ∀ f ∈ M, Single w κ f → ∃ y ∈ ι, ∀ n ∈ w, ZFSet.pair n y ∉ f

/-- A point belongs to its sets, which lie below the point and in the first set. -/
def LowH (z w κ H : ZFSet.{0}) : Prop :=
  ∀ α ∈ κ, ∀ n ∈ w, InH H α n α ∧ ∀ x ∈ κ, InH H α n x → (x = α ∨ x ∈ α) ∧ InH H α z x

/-- Finitely many sets separate `α` and `β`. -/
def FinH (M : Set ZFSet.{0}) (z w κ H : ZFSet.{0}) : Prop :=
  ∀ β ∈ κ, ∀ α ∈ β, ∀ n ∈ w, ∃ k ∈ w, ∃ e ∈ M, Single w κ e ∧
    ((InH H β n α ∧ ∀ x ∈ κ, InH H α z x → InH H β n x ∨ CovH z k α H e x) ∨
      (¬InH H β n α ∧ ∀ x ∈ κ, InH H α z x → InH H β n x → CovH z k α H e x))

/-- Countably many sets isolate the points of the copy of the Cantor set at `α`. -/
def BaseH (M : Set ZFSet.{0}) (z w κ H : ZFSet.{0}) : Prop :=
  ∀ α ∈ κ, ∀ R ∈ M, ∃ e ∈ M, Single w κ e ∧ ∀ γ ∈ α, CovH z w α H e γ ∨ ¬InH H α z γ ∨
    (∃ n ∈ w, n ∈ R ∧ ¬InH H α n γ) ∨ ∃ n ∈ w, n ∉ R ∧ InH H α n γ

/-- Some set contains unboundedly many terms of a given sequence. -/
def ReachH (M : Set ZFSet.{0}) (z κ H : ZFSet.{0}) : Prop :=
  ∀ ι ∈ κ, ∀ g ∈ M, (∀ ζ ∈ ι, ∃ α ∈ κ, ZFSet.pair ζ α ∈ g) →
    ∃ β ∈ κ, ∀ ζ ∈ ι, ∃ ξ ∈ ι, ξ ∉ ζ ∧ ∃ α ∈ κ, ZFSet.pair ξ α ∈ g ∧ InH H β z α

/-- The set `H` codes sets of points of `κ` that give the topology of a space. -/
def GoodIn (M : Set ZFSet.{0}) (z w κ H : ZFSet.{0}) : Prop :=
  IsTop κ ∧ UncH M w κ ∧ LowH z w κ H ∧ FinH M z w κ H ∧ BaseH M z w κ H ∧ ReachH M z κ H

/-- There are sets of points of an ordinal that give the topology of a first countable, initially
`ω₁`-compact space that is not compact. -/
def HasGood (M : Set ZFSet.{0}) : Prop :=
  ∃ z ∈ M, z = ∅ ∧ ∃ w ∈ M, w = ZFSet.omega ∧ ∃ κ ∈ M, ∃ H ∈ M, GoodIn M z w κ H

/-! ### Formulas -/

open PureDelta0

theorem mem₃ (r a b R : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ In₃ (ρ R) (ρ r) (ρ a) (ρ b) :=
  (PureDelta0.bex_pair_mem R ((eq 1 (r + 2)).and (isPair (a + 2) (b + 2) 0))).of_iff fun ρ ↦ by
    simp only [envCons_zero, envCons_succ, In₃]
    exact ⟨fun ⟨_, _, h, h₁, h₂⟩ ↦ h₁ ▸ h₂ ▸ h, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩

theorem memH (a b c H : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ InH (ρ H) (ρ a) (ρ b) (ρ c) :=
  (PureDelta0.bex_pair_mem H ((isPair (a + 2) (b + 2) 1).and (eq 0 (c + 2)))).of_iff fun ρ ↦ by
    simp only [envCons_zero, envCons_succ, InH]
    exact ⟨fun ⟨_, _, h, h₁, h₂⟩ ↦ h₁ ▸ h₂ ▸ h, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩

theorem mem₄ (p a n x T : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ In₄ (ρ T) (ρ p) (ρ a) (ρ n) (ρ x) := by
  refine (PureDelta0.bex_pair_mem T ((PureDelta0.bex_pair 1
    ((isPair (p + 4) (a + 4) 1).and (eq 0 (n + 4)))).and (eq 0 (x + 2)))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ, In₄]
  exact ⟨fun ⟨_, _, h, ⟨_, _, h₁, h₂, h₃⟩, h₄⟩ ↦ h₂ ▸ h₃ ▸ h₄ ▸ h₁ ▸ h,
    fun h ↦ ⟨_, _, h, ⟨_, _, rfl, rfl, rfl⟩, rfl⟩⟩

theorem isTop_def : PureFormula fun _ ρ ↦ IsTop (ρ 0) :=
  ((isOrdinal 0).and (ball 0 (bex 1 (mem 1 0)))).toPureFormula

theorem isPoset_def : PureFormula fun _ ρ ↦ IsPoset (ρ 2) (ρ 1) :=
  ((ball 1 (bex 3 (bex 4 (isPair 1 0 2)))).and ((ball 2 (pair_mem 0 0 2)).and ((ball 2 (ball 3
    (ball 4 ((pair_mem 2 1 4).imp ((pair_mem 1 0 4).imp (pair_mem 2 0 4)))))).and (bex 2 (ball 3
    (pair_mem 0 1 3)))))).toPureFormula

theorem isMono_def : PureFormula fun _ ρ ↦ IsMono (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
  (ball 2 (ball 3 ((pair_mem 0 1 3).imp (ball 5 (ball 7 (ball 7 ((mem₄ 4 2 1 0 5).imp (mem₄ 3 2 1
    0 5)))))))).toPureFormula

theorem isLow_def : PureFormula fun _ ρ ↦ IsLow (ρ 5) (ρ 4) (ρ 3) (ρ 2) (ρ 0) :=
  (ball 2 (ball 4 (ball 6 (ball 6 ((mem₄ 3 2 1 0 4).imp (((eq 0 2).or (mem 0 2)).and (mem₄ 3 2 9 0
    4))))))).toPureFormula

theorem isSelf_def : PureFormula fun _ ρ ↦ IsSelf (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
  (ball 2 (ball 4 (ball 6 (bex 5 ((pair_mem 0 3 5).and (mem₄ 0 2 1 2 4)))))).toPureFormula

theorem finAt_def :
    PureFormula fun M ρ ↦ FinAt M (ρ 10) (ρ 9) (ρ 8) (ρ 7) (ρ 6) (ρ 5) (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
  PureFormula.bex 9 (PureFormula.ex ((ball 11 (ball 11 (ball 12 ((pair_mem 2 1 3).imp ((pair_mem 2
    0 3).imp (eq 1 0)))))).and (((mem₄ 2 5 3 4 7).and (ball 9 (ball 11 ((pair_mem 1 4 10).imp
    ((mem₄ 1 6 14 0 9).imp (bex 11 ((pair_mem 0 2 11).and ((mem₄ 0 8 6 1 10).or (bex 4 (bex 8
    ((pair_mem 1 0 5).and (mem₄ 2 0 17 3 12)))))))))))).or ((ball 9 ((pair_mem 0 3 9).imp (mem₄ 0
    6 4 5 8).not)).and (ball 9 (ball 11 ((pair_mem 1 4 10).imp ((mem₄ 1 6 14 0 9).imp ((mem₄ 1 7 5
    0 9).imp (bex 11 ((pair_mem 0 2 11).and (bex 4 (bex 8 ((pair_mem 1 0 5).and (mem₄ 2 0 17 3
    12)))))))))))))).toPureFormula)

theorem baseAt_def :
    PureFormula fun M ρ ↦ BaseAt M (ρ 9) (ρ 8) (ρ 7) (ρ 6) (ρ 5) (ρ 4) (ρ 2) (ρ 1) (ρ 0) :=
  PureFormula.ex ((ball 9 (ball 9 (ball 10 ((pair_mem 2 1 3).imp ((pair_mem 2 0 3).imp (eq 1
    0)))))).and (ball 7 (ball 4 ((pair_mem 1 3 8).imp (bex 9 ((pair_mem 0 2 9).and ((bex 12 (bex 7
    ((pair_mem 1 0 5).and (mem₄ 2 0 15 3 10)))).or ((ball 10 ((pair_mem 0 1 10).imp (mem₄ 0 7 14 2
    9).not)).or ((bex 12 ((pair_mem 1 0 6).and (ball 11 ((pair_mem 0 2 11).imp (mem₄ 0 8 1 3
    10).not)))).or (bex 12 ((ball 11 ((pair_mem 0 2 11).imp (pair_mem 0 1 7).not)).and (mem₄ 1 7 0
    2 9)))))))))))).toPureFormula

theorem unbAt_def : PureFormula fun _ ρ ↦ UnbAt (ρ 9) (ρ 7) (ρ 6) (ρ 5) (ρ 4) (ρ 3) (ρ 2) (ρ 0) :=
  ((bex 7 (ball 7 (ball 5 ((pair_mem 1 3 8).imp (bex 9 ((pair_mem 0 2 9).and (bex 7 ((mem 0
    2).not.and (bex 12 ((mem₃ 2 1 0 8).and (mem₄ 2 5 15 0 10))))))))))).or (bex 3 (ball 4 ((mem 0
    1).not.imp (ball 8 (ball 10 ((pair_mem 1 4 9).imp (mem₃ 1 2 0 6).not))))))).toPureFormula

theorem uncAt_def : PureFormula fun _ ρ ↦ UncAt (ρ 8) (ρ 7) (ρ 6) (ρ 5) (ρ 3) (ρ 2) (ρ 0) :=
  ((bex 8 (bex 8 (bex 9 ((eq 1 0).not.and ((mem₃ 3 2 1 5).and (mem₃ 3 2 0 5)))))).or (bex 3 (ball
    9 (ball 8 ((pair_mem 0 3 8).imp (mem₃ 0 1 2 5).not))))).toPureFormula

theorem closed_def : PureFormula fun M ρ ↦ Closed M (ρ 4) (ρ 3) (ρ 0) :=
  PureFormula.ball 4 (PureFormula.ball 5 ((pair_mem 0 1 5).toPureFormula.imp (PureFormula.all
    ((pair_mem 2 0 3).imp (pair_mem 1 0 3)).toPureFormula)))

theorem isFin_def :
    PureFormula fun M ρ ↦ IsFin M (ρ 5) (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
  PureFormula.ball 2 (PureFormula.ball 4 (PureFormula.ball 0 (PureFormula.ball 7
    (PureFormula.bex 6 ((pair_mem 0 4 6).toPureFormula.and finAt_def)))))

theorem isBase_def :
    PureFormula fun M ρ ↦ IsBase M (ρ 5) (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
  PureFormula.ball 2 (PureFormula.ball 4 (PureFormula.all (PureFormula.bex 5
    ((pair_mem 0 3 5).toPureFormula.and baseAt_def))))

theorem isUnb_def : PureFormula fun M ρ ↦ IsUnb M (ρ 5) (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
  PureFormula.ball 3 (PureFormula.all (closed_def.imp (PureFormula.ball 4 (PureFormula.bex 5
    ((pair_mem 0 1 5).toPureFormula.and unbAt_def)))))

theorem isUnc_def : PureFormula fun M ρ ↦ IsUnc M (ρ 4) (ρ 3) (ρ 2) (ρ 1) :=
  PureFormula.bex 3 (PureFormula.all (closed_def.imp (PureFormula.ball 4 (PureFormula.bex 5
    ((pair_mem 0 1 5).toPureFormula.and uncAt_def)))))

theorem frameIn_def :
    PureFormula fun M ρ ↦ FrameIn M (ρ 5) (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
  (isTop_def.reindex (· + 3)).and (isPoset_def.and (isMono_def.and (isLow_def.and (isSelf_def.and
    (isFin_def.and (isBase_def.and (isUnb_def.and isUnc_def)))))))

theorem uncH_def : PureFormula fun M ρ ↦ UncH M (ρ 2) (ρ 1) :=
  PureFormula.bex 1 (PureFormula.all ((ball 4 (ball 4 (ball 5 ((pair_mem 2 1 3).imp ((pair_mem 2 0
    3).imp (eq 1 0)))))).imp (bex 1 (ball 5 (pair_mem 0 1 2).not))).toPureFormula)

theorem lowH_def : PureFormula fun _ ρ ↦ LowH (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
  (ball 1 (ball 3 ((memH 1 0 1 2).and (ball 3 ((memH 2
    1 0 3).imp (((eq 0 2).or (mem 0 2)).and (memH 2 6 0
    3))))))).toPureFormula

theorem finH_def : PureFormula fun M ρ ↦ FinH M (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
  PureFormula.ball 1 (PureFormula.ball 0 (PureFormula.ball 4 (PureFormula.bex 5 (PureFormula.ex
    ((ball 7 (ball 7 (ball 8 ((pair_mem 2 1 3).imp ((pair_mem 2 0 3).imp (eq 1 0)))))).and
    (((memH 4 2 3 5).and (ball 6 ((memH 4 9 0 6).imp
    ((memH 5 3 0 6).or (bex 2 (bex 5 ((pair_mem 1 0 3).and
    (memH 0 11 2 8)))))))).or ((memH 4 2 3 5).not.and
    (ball 6 ((memH 4 9 0 6).imp ((memH 5 3 0 6).imp
    (bex 2 (bex 5 ((pair_mem 1 0 3).and (memH 0 11 2
    8)))))))))).toPureFormula))))

theorem baseH_def : PureFormula fun M ρ ↦ BaseH M (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
  PureFormula.ball 1 (PureFormula.all (PureFormula.ex ((ball 5 (ball 5 (ball 6 ((pair_mem 2 1
    3).imp ((pair_mem 2 0 3).imp (eq 1 0)))))).and (ball 2 ((bex 6 (bex 4 ((pair_mem 1 0 3).and
    (memH 0 9 2 6)))).or ((memH 3 7 0 4).not.or ((bex
    6 ((mem 0 3).and (memH 4 0 1 5).not)).or (bex 6 ((mem 0 3).not.and
    (memH 4 0 1 5)))))))).toPureFormula))

theorem reachH_def : PureFormula fun M ρ ↦ ReachH M (ρ 3) (ρ 1) (ρ 0) :=
  PureFormula.ball 1 (PureFormula.all ((ball 1 (bex 4 (pair_mem 1 0 2))).imp (bex 3 (ball 2 (bex 3
    ((mem 0 1).not.and (bex 6 ((pair_mem 1 0 4).and (memH 3 9 0
    6)))))))).toPureFormula)

theorem goodIn_def : PureFormula fun M ρ ↦ GoodIn M (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
  (isTop_def.reindex (· + 1)).and (uncH_def.and (lowH_def.and (finH_def.and
    (baseH_def.and reachH_def))))

/-- The existence of an approximation is expressed by a sentence. -/
theorem exists_frame_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ HasFrame M) := by
  have hd : PureFormula fun M _ ↦ HasFrame M :=
    PureFormula.ex ((isEmpty 0).toPureFormula.and (PureFormula.ex ((isOmega 0).toPureFormula.and
      (PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex frameIn_def)))))))
  obtain ⟨φ, hφ⟩ := hd.exists_formula
  exact ⟨_, isSentence_closeAll φ, fun M _ ↦ realize_closeAll
    (TransitiveModel.nonempty (M := M)) φ.freeBound φ _ (hφ M TransitiveModel.trans) (fun _ ↦ ∅)
    fun _ ↦ TransitiveModel.empty_mem M⟩

/-- The existence of the sets of points is expressed by a sentence. -/
theorem exists_good_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ HasGood M) := by
  have hd : PureFormula fun M _ ↦ HasGood M :=
    PureFormula.ex ((isEmpty 0).toPureFormula.and (PureFormula.ex ((isOmega 0).toPureFormula.and
      (PureFormula.ex (PureFormula.ex goodIn_def)))))
  obtain ⟨φ, hφ⟩ := hd.exists_formula
  exact ⟨_, isSentence_closeAll φ, fun M _ ↦ realize_closeAll
    (TransitiveModel.nonempty (M := M)) φ.freeBound φ _ (hφ M TransitiveModel.trans) (fun _ ↦ ∅)
    fun _ ↦ TransitiveModel.empty_mem M⟩

end TopologyByExample.OpenProblems.Resolved.GenericSpace
