/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Evaluation

/-!
# Building the record hierarchy by well-founded recursion

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record

variable {L : Type} [LinearOrder L] [WellFoundedLT L]

theorem meaning_agree {f g : Table L} {a : L} (h : ∀ t < mark a, f t = g t)
    (k : Tag) {l} (hl : Inside (Iio a) l) :
    meaning f a k l = meaning g a k l := by
  by_cases he : k = firstTag
  · simp [meaning, he]
  have hc : Chosen (prior f a) k l = Chosen (prior g a) k l := by
    have hj : Fits (prior f a) k l = Fits (prior g a) k l := by
      funext w
      exact propext (and_congr Iff.rfl (and_congr Iff.rfl (test_agree h _ hl _)))
    funext z
    simp only [Chosen, hj]
  by_cases hh : ∃ w, Chosen (prior f a) k l w
  · obtain ⟨w, hw⟩ := hh
    rw [meaning_of_chosen he hw, meaning_of_chosen he (show Chosen (prior g a) k l w from hc ▸ hw)]
    exact congrArg _ (List.map_congr_left fun t ht ↦
      congrArg Cell.value (h t (hw.1.2.2.1 t ht)))
  rw [meaning_none he hh, meaning_none he (hc ▸ hh)]

theorem update_agree {f g : Table L} {x : Record L} (h : ∀ t < x, f t = g t) :
    update f x = update g x := by
  induction x using cases_record with
  | hb => rfl
  | hm a k l hl =>
    have hh : ∀ t < mark a, f t = g t := fun t ht ↦ h t (lt_iff.mpr (Or.inl (lt_mark_iff.mp ht)))
    change Cell.mk (test (prior f a) k l) (meaning f a k l) =
      Cell.mk (test (prior g a) k l) (meaning g a k l)
    rw [meaning_agree hh _ hl, show test (prior f a) k l = test (prior g a) k l from
      funext fun w ↦ propext (test_agree hh _ hl w)]

/-- A completed table. -/
def Complete (f : Table L) : Prop := ∀ x, f x = update f x

theorem exists_complete (L : Type) [LinearOrder L] [WellFoundedLT L] :
    ∃ f : Table L, Complete f := by
  let F (x : Record L) (old : ∀ t, t < x → Cell L) : Cell L :=
    update (fun t ↦ if h : t < x then old t h else ⟨fun _ ↦ False, ∅⟩) x
  let f : Table L := wellFounded_lt.fix F
  refine ⟨f, fun t ↦ ?_⟩
  have h : f t = F t (fun s _ ↦ f s) := WellFounded.fix_eq _ _ _
  rw [h]
  exact update_agree fun s hs ↦ dite_eq_left hs

namespace Complete

variable {f : Table L} (h : Complete f)

theorem base_row (hf : Complete f) (c : Label) : f (base c) = ⟨fun _ ↦ False, ∅⟩ := hf _

include h

theorem value_mark (a : L) : (f (mark a)).value = (number a).toZFSet := by
  rw [h]
  change meaning f a firstTag [] = _
  simp [meaning]

theorem row (a : L) (k : Tag) (l : List L) (hl : Inside (Iio a) l) :
    f (make a k l hl) = ⟨test (prior f a) k l, meaning f a k l⟩ := h _

end Complete

end TopologyByExample.Approachability
