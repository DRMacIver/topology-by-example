/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Table

/-!
# The recursive assignment of sets to records

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Forcing Record

variable {L : Type} [LinearOrder L]

/-- The query associated with a tag is run on earlier records followed by
the ordinal parameters stored in the record. -/
def test (M : Frame (Record L)) (k : Tag) (l : List L) (w : List (Record L)) : Prop :=
  Inside M.carrier w ∧ (instruction k).1.eval M (w ++ l.map mark)

/-- The admissible parameter lists for the set definition. -/
def Fits (M : Frame (Record L)) (k : Tag) (l : List L) (w : List (Record L)) : Prop :=
  w.length = (instruction k).2.2 ∧ (∀ x ∈ w, Staged x) ∧ test M k l w

/-- A unique list of set codes picked by the query. -/
def Chosen (M : Frame (Record L)) (k : Tag) (l : List L) (w : List (Record L)) : Prop :=
  Fits M k l w ∧ ∀ z, Fits M k l z → z = w

theorem Chosen.unique {M : Frame (Record L)} {k l w z}
    (h : Chosen M k l w) (h' : Chosen M k l z) : w = z := h'.2 w h.1

/-- The ordinal represented by an element of the well-order. -/
def number [WellFoundedLT L] (a : L) : Ordinal.{0} := Ordinal.typein (α := L) (· < ·) a

theorem number_lt [WellFoundedLT L] {a b : L} : number a < number b ↔ a < b :=
  Ordinal.typein_lt_typein (α := L) (· < ·)

variable [WellFoundedLT L]

open scoped Classical in
/-- Apply the set formula to its chosen parameters, using the empty set if the
choice fails. The first tag always represents the ordinal itself. -/
def meaning (f : Table L) (a : L) (k : Tag) (l : List L) : ZFSet.{0} :=
  if k = firstTag then (number a).toZFSet
  else if h : ∃ w, Chosen (prior f a) k l w then
    subsetBy (lStage (number a)) (instruction k).2.1 (h.choose.map fun t ↦ (f t).value)
  else ∅

theorem meaning_of_chosen {f : Table L} {a : L} {k : Tag} {l w}
    (hk : k ≠ firstTag) (h : Chosen (prior f a) k l w) :
    meaning f a k l =
      subsetBy (lStage (number a)) (instruction k).2.1 (w.map fun t ↦ (f t).value) := by
  have he : ∃ w, Chosen (prior f a) k l w := ⟨w, h⟩
  rw [meaning, ite_eq_right hk, dite_eq_left he, he.choose_spec.unique h]

theorem meaning_none {f : Table L} {a : L} {k : Tag} {l}
    (hk : k ≠ firstTag) (h : ¬ ∃ w, Chosen (prior f a) k l w) :
    meaning f a k l = ∅ := by rw [meaning, ite_eq_right hk, dite_eq_right h]

/-- The row assigned to a record according to the earlier entries. -/
def update (f : Table L) (x : Record L) : Cell L :=
  WithBot.recBotCoe ⟨fun _ ↦ False, ∅⟩
    (fun a ↦ ⟨test (prior f a) x.tag x.args, meaning f a x.tag x.args⟩) x.level

omit [WellFoundedLT L] in
theorem test_agree {f g : Table L} {a : L} (h : ∀ t < mark a, f t = g t)
    (k : Tag) {l} (hl : Inside (Iio a) l) (w) :
    test (prior f a) k l w ↔ test (prior g a) k l w := by
  refine and_congr_right fun hw ↦ eval_agree (s := Iio (mark a)) h _
    (inside_append.mpr ⟨hw, ?_⟩)
  rintro _ hi
  obtain ⟨i, him, rfl⟩ := List.mem_map.mp hi
  exact mark_lt_mark.mpr (hl _ him)

end TopologyByExample.Approachability
