/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsStatement
public import TopologyByExample.Forcing.Definability.PureNotions

/-!
# Expressing the row principle in set theory

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open ThinBranch

open PureDelta0

theorem below_def (C I : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Below T (ρ C) (ρ I)) :=
  (isOrdinal I).toPureFormula.and (PureFormula.ball I (PureFormula.hasInjectionIn 0 (C + 1)))

theorem next_def (C I : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Next T (ρ C) (ρ I)) :=
  (below_def C I).and (PureFormula.hasInjectionIn I C).not

theorem high_def (I D W : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    High (ρ I) (ρ D) (ρ W)) :=
  ball D (ball (I + 1) (bex (I + 2) ((mem 1 0).and (pair_mem 2 0 (W + 3)))))

theorem apart_def (I D W : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Apart (ρ I) (ρ D) (ρ W)) :=
  ball D (ball (D + 1) ((PureDelta0.eq 1 0).not.imp (bex (I + 2) (ball (I + 3)
    ((pair_mem 3 0 (W + 4)).imp ((pair_mem 2 0 (W + 4)).imp (mem 0 1)))))))

theorem small_def (w I D F : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Small T (ρ w) (ρ I) (ρ D) (ρ F)) :=
  PureFormula.ball D (PureFormula.ex ((subset 0 (I + 2)).toPureFormula.and
    ((PureFormula.hasInjectionIn 0 (w + 2)).and
      (ball (I + 2) ((pair_mem 2 0 (F + 3)).imp (mem 0 1))).toPureFormula)))

theorem contains_def (I F R S : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Contains (ρ I) (ρ F) (ρ R) (ρ S)) :=
  ball R (ball (I + 1) ((pair_mem 1 0 (F + 2)).imp (mem 0 (S + 2))))

theorem same_def (I D W R S : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦
    Same (ρ I) (ρ D) (ρ W) (ρ R) (ρ S)) :=
  ball D (bex (R + 1) (bex (I + 2) (ball (S + 3)
    ((pair_mem 3 0 (W + 4)).iff ((pair_mem 2 0 (W + 4)).and (mem 0 1))))))

theorem capture_def (w I D W : ℕ) : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦
    Capture T (ρ w) (ρ I) (ρ D) (ρ W)) :=
  PureFormula.all ((small_def (w + 1) (I + 1) (D + 1) 0).imp
    (PureFormula.ex ((subset 0 (D + 2)).toPureFormula.and
      ((PureFormula.hasInjectionIn 0 (w + 2)).and
        (PureFormula.ex ((subset 0 (I + 3)).toPureFormula.and
          ((PureFormula.hasInjectionIn 0 (w + 3)).and
            ((contains_def (I + 3) 2 1 0).and
              (same_def (I + 3) (D + 3) (W + 3) 1 0)).toPureFormula)))))))

theorem statement_def (w : ℕ) :
    PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦ Statement T (ρ w)) :=
  PureFormula.ex (PureFormula.ex (PureFormula.ex (PureFormula.ex
    ((next_def (w + 4) 3).and ((next_def 3 2).and
      ((PureFormula.hasInjectionIn 1 2).not.and ((high_def 2 1 0).toPureFormula.and
        ((apart_def 2 1 0).toPureFormula.and (capture_def (w + 4) 2 1 0)))))))))

theorem statement_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], Satisfies T φ ↔ Statement T ZFSet.omega :=
  sentence_of (statement_def 0)

end TopologyByExample.Forcing.TaggedRows
