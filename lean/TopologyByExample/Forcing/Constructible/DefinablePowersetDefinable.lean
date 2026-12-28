/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.DefinablePowerset
public import TopologyByExample.Forcing.Satisfaction.Definable

/-!
# Parameter-free definitions of the definable power set

The definable power set and its well-order are given by formulas with bounded quantifiers from the
set, its order, the coded formulas and the satisfaction relation.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

theorem pureDelta0_definesIn (w A F S y φ s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => DefinesIn (ρ w) (ρ A) (ρ F) (ρ S) (ρ y) (ρ φ) (ρ s)) :=
  ((PureDelta0.subset y A).and
    (PureDelta0.ball A ((PureDelta0.mem 0 (y + 1)).iff
      (PureDelta0.bex (F + 1) ((pureDelta0_isConsFinSeq (w + 2) (A + 2) 1 (s + 2) 0).and
        (PureDelta0.pair_mem (φ + 2) 0 (S + 2))))))).of_iff fun _ => Iff.rfl

theorem pureDelta0_isDefPowerset (w A F C S D : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsDefPowerset (ρ w) (ρ A) (ρ F) (ρ C) (ρ S) (ρ D)) :=
  ((PureDelta0.ball D (PureDelta0.bex (C + 1) (PureDelta0.bex (F + 2)
      (pureDelta0_definesIn (w + 3) (A + 3) (F + 3) (S + 3) 2 1 0)))).and
   (PureDelta0.ball C (PureDelta0.ball (F + 1) (PureDelta0.bex (D + 2)
      (pureDelta0_definesIn (w + 3) (A + 3) (F + 3) (S + 3) 0 2 1))))).of_iff fun _ => Iff.rfl

theorem pureDelta0_lexFinSeqLt (w A R s₁ s₂ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => LexFinSeqLt (ρ w) (ρ A) (ρ R) (ρ s₁) (ρ s₂)) :=
  (PureDelta0.bex w (PureDelta0.bex (w + 1)
    ((PureDelta0.isFunc 1 (A + 2) (s₁ + 2)).and
     ((PureDelta0.isFunc 0 (A + 2) (s₂ + 2)).and
      ((PureDelta0.mem 1 0).or
       ((PureDelta0.eq 1 0).and
        (PureDelta0.bex 1
          ((PureDelta0.ball 0 (PureDelta0.ball (A + 4)
            ((PureDelta0.pair_mem 1 0 (s₁ + 5)).imp (PureDelta0.pair_mem 1 0 (s₂ + 5))))).and
           (PureDelta0.bex (A + 3) (PureDelta0.bex (A + 4)
            ((PureDelta0.pair_mem 2 1 (s₁ + 5)).and
             ((PureDelta0.pair_mem 2 0 (s₂ + 5)).and
              (PureDelta0.pair_mem 1 0 (R + 5)))))))))))))).of_iff fun _ => Iff.rfl

theorem pureDelta0_codePairLt (w A O R φ₁ s₁ φ₂ s₂ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      CodePairLt (ρ w) (ρ A) (ρ O) (ρ R) (ρ φ₁) (ρ s₁) (ρ φ₂) (ρ s₂)) :=
  ((PureDelta0.pair_mem φ₁ φ₂ O).or
    ((PureDelta0.eq φ₁ φ₂).and (pureDelta0_lexFinSeqLt w A R s₁ s₂))).of_iff fun _ => Iff.rfl

theorem pureDelta0_isLeastDef (w A F C S O R y φ s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsLeastDef (ρ w) (ρ A) (ρ F) (ρ C) (ρ S) (ρ O) (ρ R) (ρ y) (ρ φ) (ρ s)) :=
    ((PureDelta0.mem φ C).and
      ((PureDelta0.mem s F).and
       ((pureDelta0_definesIn w A F S y φ s).and
        (PureDelta0.ball C (PureDelta0.ball (F + 1)
          ((pureDelta0_definesIn (w + 2) (A + 2) (F + 2) (S + 2) (y + 2) 1 0).imp
            (pureDelta0_codePairLt (w + 2) (A + 2) (O + 2) (R + 2)
              1 0 (φ + 2) (s + 2)).not)))))).of_iff
      fun _ => Iff.rfl

theorem pureDelta0_isDefPowersetOrder (w A F C S O R D R' : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsDefPowersetOrder (ρ w) (ρ A) (ρ F) (ρ C) (ρ S) (ρ O) (ρ R) (ρ D) (ρ R')) := by
  have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ R', ∃ y₁ ∈ ρ D, ∃ y₂ ∈ ρ D, p = ZFSet.pair y₁ y₂) :=
    PureDelta0.ball R' (PureDelta0.bex (D + 1) (PureDelta0.bex (D + 2) (PureDelta0.isPair 1 0 2)))
  have hRel := PureDelta0.ball D (PureDelta0.ball (D + 1)
    ((PureDelta0.pair_mem 1 0 (R' + 2)).iff
      (((PureDelta0.mem 1 (A + 2)).and ((PureDelta0.mem 0 (A + 2)).and
          (PureDelta0.pair_mem 1 0 (R + 2)))).or
       (((PureDelta0.mem 1 (A + 2)).and (PureDelta0.mem 0 (A + 2)).not).or
        (((PureDelta0.mem 1 (A + 2)).not).and (((PureDelta0.mem 0 (A + 2)).not).and
          (PureDelta0.bex (C + 2) (PureDelta0.bex (F + 3)
            (PureDelta0.bex (C + 4) (PureDelta0.bex (F + 5)
              ((pureDelta0_isLeastDef (w + 6) (A + 6) (F + 6) (C + 6) (S + 6)
                  (O + 6) (R + 6) 5 3 2).and
               ((pureDelta0_isLeastDef (w + 6) (A + 6) (F + 6) (C + 6) (S + 6)
                  (O + 6) (R + 6) 4 1 0).and
                (pureDelta0_codePairLt (w + 6) (A + 6) (O + 6) (R + 6) 3 2 1 0)))))))))))))
  exact (hSub.and hRel).of_iff fun _ => Iff.rfl

end TopologyByExample.Forcing
