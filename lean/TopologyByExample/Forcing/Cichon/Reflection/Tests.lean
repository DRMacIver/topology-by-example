/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Interpret
public import TopologyByExample.Forcing.Cichon.Category.Read
public import TopologyByExample.Forcing.Cichon.Localization.Relations

/-!
# Reading the four tests on internal reals

Each test uses only integer comparisons, the tables for slaloms and small
clopens, and countable quantifiers. The Boolean values therefore agree
with the indicated tests applied to the reals read at a generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter hiding map_inf map_bot map_top
open Preparation Cichon Point

/-- The relations of localization, null-set avoidance, eventual domination
and eventual difference, read on actual sequences of natural numbers. -/
def relation (i : Fin 4) (x y : ℕ → ℕ) : Prop :=
  match i with
  | 0 => Localized x y
  | 1 => ¬ Visits x (bits y)
  | 2 => ∃ N : ℕ, ∀ n ≥ N, x n ≤ y n
  | 3 => ¬ Agrees x y

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- Evaluation at points satisfying the specified countable tests. -/
theorem read_relation (i : Fin 4) (x y : RealName B) :
    ∀ᶠ w in evaluations B, w (rel i x y) ↔ relation i (real w x) (real w y) := by
  match i with
  | 0 => exact eventually_localized x y
  | 1 =>
    filter_upwards [eventually_visits x y] with w h
    rw [nullSet, map_compl'] at h
    exact (not_not (a := w (rel 1 x y))).symm.trans (not_congr h)
  | 2 =>
    let f (n : ℕ) := NatName.test (· ≤ ·) (x n) (y n)
    filter_upwards [eventually_iSup (fun N => ⨅ n ≥ N, f n),
      eventually_countable_forall.mpr (fun N => eventually_iInf₂ (fun n (_ : n ≥ N) => f n)),
      eventually_countable_forall.mpr fun n => eventually_test (· ≤ ·) (x n) (y n)]
      with w hw hi ht
    exact hw.trans (exists_congr fun N => (hi N).trans
      (forall_congr' fun n => forall_congr' fun _ => ht n))
  | 3 => exact rel_three_rep x y

variable [Nontrivial B]

theorem interprets_rel (i : Fin 4) : Interprets (@rel B _ i) (fun _ => relation i) :=
  Interprets.of_points (read_relation i)

theorem interprets_eq : Interprets (@realEq B _) (fun _ => Eq) :=
  Interprets.of_points realEq_rep

theorem interprets_nullSet : Interprets (@nullSet B _) (fun _ x y => Visits x (bits y)) :=
  Interprets.of_points eventually_visits

end TopologyByExample.Forcing.Reflection
