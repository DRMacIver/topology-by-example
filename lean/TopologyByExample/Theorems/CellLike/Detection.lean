/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LineLoop

/-!
# Detection of additive operations

Evaluation on the product of the degree-one classes detects every
operation. First loop, which corresponds to multiplication by a
further degree-one class and integration. The kernel of looping is
detected in turn since the universal product has polynomial cohomology
and hence no nonzero element with vanishing square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace SqOp

open LineProduct

variable {p q : ℕ}

theorem vanish_loop (a : SqOp (p + 1) (q + 1)) (h : a.run (lines (p + 1)) = 0) :
    (loop a).run (lines p) = 0 := by
  rw [line_loop _ (universal _).pure]
  have hh := LineProduct.cons (pure_act (fst (Space 1) _) (Space.pure_fundamental 1))
    ((universal p).pull (snd (Space 1) _))
  rw [vanish_lift a h hh, map_zero]

theorem vanish_root (a : SqOp p q) (h : ((top q).comp a).run (lines p) = 0) :
    a.run (lines p) = 0 := by
  rw [run_comp, run_top (a.run_pure _)] at h
  exact EM.square_injective (FiniteDegrees.of_finite _) (fun _ ↦ Nat.one_pos)
    (a.run_pure _) h

theorem vanish_square {a : SqOp p q} {n : ℕ} (b : SqOp p n) (he : n + n = q)
    (hb : ((top n).comp b).val = a.val) (h : a.run (lines p) = 0) :
    b.run (lines p) = 0 := by
  subst q
  have e : (top n).comp b = a := Subtype.ext hb
  exact vanish_root b (e.symm ▸ h)

theorem detect (a : SqOp p q) (h : a.run (lines p) = 0) : a = 0 := by
  induction q using Nat.strong_induction_on generalizing p with
  | ind q ih =>
    cases p with
    | zero =>
      cases q with
      | zero =>
        rcases diagonal a with e | e
        · exact e
        · rw [e, run_id, (universal _).pure.grade_eq, (universal _).eq_one] at h
          exact (H.one_ne_zero (Classifier.origin _ True 0) h).elim
      | succ q => exact a.zero_left (Nat.succ_pos _)
    | succ p =>
      cases q with
      | zero => exact zero_of_lt _ (Nat.succ_pos _)
      | succ q =>
        have hl := ih q (Nat.lt_succ_self _) _ (vanish_loop a h)
        by_contra ha
        obtain ⟨n, hn, b, hb⟩ := kernel_of_ne_zero ha hl
        have he := ih n (by omega) b (vanish_square b hn hb h)
        rw [he, comp_zero, Submodule.coe_zero] at hb
        exact ha (Subtype.ext hb.symm)

theorem detect_eq {a b : SqOp p q} (h : a.run (lines p) = b.run (lines p)) : a = b := by
  apply eq_of_sum_zero
  apply detect
  rw [run_add, h, twice_zero]

theorem line_ext {a b : SqOp p q}
    (h : ∀ {X : SSet.{0}} {x : H X}, LineProduct p x → a.run x = b.run x) :
    a = b := detect_eq (h (universal _))

end SqOp

end TopologyByExample.CellLike
