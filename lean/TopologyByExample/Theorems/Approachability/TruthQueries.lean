/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.SyntaxQueries

/-!
# Testing satisfaction at an arbitrary lower level

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Record

variable {L A : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L}
    {a : A → L} {v w : List (A → Record L)} {x : A → Record L}

theorem Complete.answer_below (hf : Complete f) {x : Record L} {b : L} (hx : x < mark b)
    {u} (h : (f x).answer u) : Inside (Iio (mark b)) u := by
  induction x using cases_record with
  | hb c => rw [hf.base_row] at h; exact False.elim h
  | hm t k l hl =>
    rw [hf.row] at h
    have htb : t < b := WithBot.coe_lt_coe.mp (lt_mark_iff.mp hx)
    exact h.1.mono (Iio_subset_Iio (mark_lt_mark.mpr htb).le)

theorem Described.answer_query (hx : Described a v x) (h : DescribesList a v w)
    (hf : Complete f) :
    Reads (Before f a) v (fun i ↦ (f (x i)).answer (values w i)) := by
  cases hx with
  | earlier hm ht =>
    rcases h.dichotomy with ⟨hw, _⟩ | hw
    · exact (read_rel (M := Before f a) (u := x :: w) 1
        (List.cons_subset.mpr ⟨hm, hw⟩)).congr fun _ ↦ Iff.rfl
    · exact (read_const False).congr fun i ↦
        iff_of_false id fun ha ↦ hw i (hf.answer_below (ht i) ha)
  | @top k p hp hd =>
    rcases h.dichotomy with ⟨hw, hi⟩ | hw
    · have hs := List.append_subset.mpr ⟨hw, hp⟩
      apply (read_query (M := Before f a) (instruction k).1 hs).congr
      intro i
      rw [hd.answer hf, test, values_append, hd.args]
      exact (and_iff_right (hi i)).symm
    · apply (read_const False).congr
      intro i
      rw [hd.answer hf, test]
      exact iff_of_false id fun he ↦ hw i he.1

end TopologyByExample.Approachability
