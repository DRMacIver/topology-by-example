/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Internal
public import TopologyByExample.Forcing.Definability.PureNotions
public import TopologyByExample.Forcing.Principles.Sentences

/-!
# Splitting reals indexed by the countable ordinals

We express the support and coloring requirements for a transitive model. A test for the
coloring requirement consists of two sequences `A`, `B` of codes, indexed by `ω₁`, each code
supported off a given index `i`. Working with sequences lets us preserve this principle
under forcing which adds no new sequences of length `ω₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

namespace Ranked

/-- The set `D` contains all supports and codes in the support relation. -/
@[expose] def Covers (M : Set ZFSet.{u}) (D N : ZFSet.{u}) : Prop :=
  ∀ C ∈ M, ∀ E ∈ M, ZFSet.pair C E ∈ N → C ∈ D ∧ E ∈ D

/-- Each value of the function has a support omitting `i`. -/
@[expose] def Off (o D N i A : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc o D A ∧ ∀ t ∈ o, ∀ X ∈ D, ZFSet.pair t X ∈ A →
    ∃ C ∈ D, ZFSet.pair C X ∈ N ∧ i ∉ C

/-- The level of the first difference of two rows. -/
@[expose] def Level (X L Z j a n : ZFSet.{u}) : Prop :=
  ∃ d ∈ a, ZFSet.pair d n ∈ L ∧ (ZFSet.pair j d ∈ X ↔ ZFSet.pair j d ∉ Z) ∧
    ∀ b ∈ d, (ZFSet.pair j b ∈ X ↔ ZFSet.pair j b ∈ Z)

/-- A level between the `t`-th and the `u`-th codes, using the numbering of the former. -/
@[expose] def At (D A B j a t u n : ZFSet.{u}) : Prop :=
  ∃ X ∈ D, ∃ L ∈ D, ∃ Z ∈ D, ZFSet.pair t X ∈ A ∧ ZFSet.pair t L ∈ B ∧
    ZFSet.pair u Z ∈ A ∧ Level X L Z j a n

/-- All levels greater than `m` have the same bit, represented by `m ∈ v`. -/
@[expose] def Homogeneous (w o D r i j a m v A B : ZFSet.{u}) : Prop :=
  ∀ t ∈ o, ∀ u ∈ o, ∀ n ∈ w, At D A B j a t u n → m ∈ n → (ZFSet.pair i n ∈ r ↔ m ∈ v)

/-- Within a class given by the same values of `K` and `c`, all levels are bounded by
the value of `K`. -/
@[expose] def Bounds (w o D A B j a K c : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc o w K ∧ ZFSet.IsFunc o w c ∧
    ∀ t ∈ o, ∀ u ∈ o, ∀ n ∈ w, At D A B j a t u n → ∀ k ∈ w, ∀ l ∈ w,
      ZFSet.pair t k ∈ K → ZFSet.pair u k ∈ K → ZFSet.pair t l ∈ c → ZFSet.pair u l ∈ c →
        n ∈ k ∨ n = k

/-- Homogeneous tests have a countable coloring bounding the levels. -/
@[expose] def BoundedPairsIn (M : Set ZFSet.{u}) (w o D r N : ZFSet.{u}) : Prop :=
  ∀ i ∈ o, ∀ j ∈ o, ∀ a ∈ o, ∀ m ∈ w, ∀ v ∈ w, ∀ A ∈ M, ∀ B ∈ M,
    Off o D N i A → Off o D N i B → Homogeneous w o D r i j a m v A B →
      ∃ K ∈ M, ∃ c ∈ M, Bounds w o D A B j a K c

/-- The principle with the ordinals `ω` and `ω₁` as parameters. -/
@[expose] def Statement (M : Set ZFSet.{u}) (o w : ZFSet.{u}) : Prop :=
  ∃ r ∈ M, ∃ N ∈ M, ∃ D ∈ M, HasSupportsIn M w o o r N ∧ Covers M D N ∧
    BoundedPairsIn M w o D r N

open PureDelta0

private theorem off_def (o D N i A : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Off (ρ o) (ρ D) (ρ N) (ρ i) (ρ A)) :=
  (isFunc o D A).and (ball o (ball (D + 1) ((pair_mem 1 0 (A + 2)).imp
    (bex (D + 2) ((pair_mem 0 1 (N + 3)).and (mem (i + 3) 0).not)))))

theorem Level.pureDelta0 (X L Z j a n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Level (ρ X) (ρ L) (ρ Z) (ρ j) (ρ a) (ρ n)) :=
  bex a ((pair_mem 0 (n + 1) (L + 1)).and
    (((pair_mem (j + 1) 0 (X + 1)).iff (pair_mem (j + 1) 0 (Z + 1)).not).and
      (ball 0 ((pair_mem (j + 2) 0 (X + 2)).iff (pair_mem (j + 2) 0 (Z + 2))))))

private theorem at_def (D A B j a t u n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ At (ρ D) (ρ A) (ρ B) (ρ j) (ρ a) (ρ t) (ρ u) (ρ n)) :=
  bex D (bex (D + 1) (bex (D + 2) ((pair_mem (t + 3) 2 (A + 3)).and
    ((pair_mem (t + 3) 1 (B + 3)).and ((pair_mem (u + 3) 0 (A + 3)).and
      (Level.pureDelta0 2 1 0 (j + 3) (a + 3) (n + 3)))))))

theorem Homogeneous.pureDelta0 (w o D r i j a m v A B : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Homogeneous (ρ w) (ρ o) (ρ D) (ρ r) (ρ i)
      (ρ j) (ρ a) (ρ m) (ρ v) (ρ A) (ρ B)) :=
  ball o (ball (o + 1) (ball (w + 2)
    ((at_def (D + 3) (A + 3) (B + 3) (j + 3) (a + 3) 2 1 0).imp
      ((mem (m + 3) 0).imp ((pair_mem (i + 3) 0 (r + 3)).iff (mem (m + 3) (v + 3)))))))

theorem Bounds.pureDelta0 (w o D A B j a K c : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Bounds (ρ w) (ρ o) (ρ D) (ρ A) (ρ B) (ρ j)
      (ρ a) (ρ K) (ρ c)) := by
  have h := (pair_mem.{u} 4 1 (K + 5)).imp ((pair_mem 3 1 (K + 5)).imp
    ((pair_mem 4 0 (c + 5)).imp ((pair_mem 3 0 (c + 5)).imp ((mem 2 1).or (eq 2 1)))))
  exact (isFunc o w K).and ((isFunc o w c).and (ball o (ball (o + 1) (ball (w + 2)
    ((at_def (D + 3) (A + 3) (B + 3) (j + 3) (a + 3) 2 1 0).imp
      (ball (w + 3) (ball (w + 4) h)))))))

theorem BoundedPairsIn.pureFormula (w o D r N : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ BoundedPairsIn T (ρ w) (ρ o) (ρ D) (ρ r) (ρ N)) :=
  .ball o (.ball (o + 1) (.ball (o + 2) (.ball (w + 3) (.ball (w + 4) (.all (.all
    ((off_def (o + 7) (D + 7) (N + 7) 6 1).toPureFormula.imp
      ((off_def (o + 7) (D + 7) (N + 7) 6 0).toPureFormula.imp
        ((Homogeneous.pureDelta0 (w + 7) (o + 7) (D + 7) (r + 7) 6 5 4 3 2 1 0).toPureFormula.imp
          (.ex (.ex
            ((Bounds.pureDelta0 (w + 9) (o + 9) (D + 9) 3 2 7 6 1 0).toPureFormula))))))))))))

theorem Statement.pureFormula :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ Statement T (ρ 0) (ρ 1)) := by
  have h := PureFormula.all (.all ((pair_mem.{u} 1 0 3).imp
    ((mem 1 2).and (mem 0 2))).toPureFormula)
  exact .ex (.ex (.ex ((HasSupportsIn.pureFormula 4 3 3 2 1).and
    (h.and (BoundedPairsIn.pureFormula 4 3 0 2 1)))))

end Ranked

/-- The model has splitting reals indexed by `ω₁` with countable supports and the
coloring property. -/
@[expose] def RankedSplittingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  Ranked.Statement M (aleph1In M) ZFSet.omega

theorem RankedSplittingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ RankedSplittingIn M) :=
  PureFormula.exists_sentence_aleph1 (P := Ranked.Statement) Ranked.Statement.pureFormula

end TopologyByExample.Forcing.SplittingCompacta
