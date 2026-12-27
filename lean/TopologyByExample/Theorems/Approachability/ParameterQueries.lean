/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.SetQueries

/-!
# Testing parameter lists in earlier levels

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Forcing Record

variable {L A : Type} [LinearOrder L] {f : Table L} {a : A → L}
    {v w p : List (A → Record L)}

theorem read_staged_list (hw : w ⊆ v) :
    Reads (Before f a) v (fun i ↦ ∀ t ∈ values w i, Staged t) := by
  induction w with
  | nil => simpa using read_const (M := Before f a) (v := v) True
  | cons x w ih =>
    obtain ⟨hx, hw⟩ := List.cons_subset.mp hw
    exact ((read_staged hx).and (ih hw)).congr fun _ ↦ by simp

theorem read_fits (k : Tag) {l : A → List L} (hp : p ⊆ v)
    (he : ∀ i, values p i = (l i).map mark)
    (hw : w ⊆ v) (hi : ∀ i, Inside (Iio (mark (a i))) (values w i)) :
    Reads (Before f a) v (fun i ↦ Fits (prior f (a i)) k (l i) (values w i)) := by
  have h := read_const (M := Before f a) (v := v) (w.length = (instruction k).2.2)
  have hq := read_query (M := Before f a) (instruction k).1 (List.append_subset.mpr ⟨hw, hp⟩)
  apply (h.and ((read_staged_list hw).and hq)).congr
  intro i
  rw [Fits, test, values_append, he, and_iff_right (show
    Inside (prior f (a i)).carrier (values w i) from hi i)]
  simp only [values, List.length_map, Before, Function.comp_apply]

theorem read_chosen (k : Tag) {l : A → List L} (hp : p ⊆ v)
    (he : ∀ i, values p i = (l i).map mark)
    (hw : w ⊆ v) (hi : ∀ i, Inside (Iio (mark (a i))) (values w i)) :
    Reads (Before f a) v (fun i ↦ Chosen (prior f (a i)) k (l i) (values w i)) := by
  let n := (instruction k).2.2
  let R (i : A) (z : List (Record L)) := Fits (prior f (a i)) k (l i) z ∧ z ≠ values w i
  have hr : Reads (Before f a) v (fun i ↦ ∃ z : List (Record L),
      z.length = n ∧ Inside (Iio (mark (a i))) z ∧ R i z) := by
    apply read_exs n (R := R)
    intro B g u z e hz _ hd
    have h := read_fits (f := f) (a := a ∘ g) (l := l ∘ g) k (e.sub hp)
      (fun b ↦ by rw [values_map, he]; rfl) hz hd
    exact h.and ((read_word_eq hz (e.sub hw)).neg.congr fun _ ↦ by rw [values_map])
  refine ((read_fits (f := f) k hp he hw hi).and hr.neg).congr fun i ↦ ?_
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · intro h z hz
    by_contra he
    exact h ⟨z, hz.1, hz.2.2.1, hz, he⟩
  · rintro h ⟨z, _, _, hz, hne⟩
    exact hne (h z hz)

theorem read_formula [WellFoundedLT L] (hf : Complete f) (φ : ZFFormula) (hw : w ⊆ v) :
    Reads (Before f a) v (fun i ↦ Realize {z | z ∈ lStage (number (a i))} φ
      (envOfList ((values w i).map fun t ↦ (f t).value))) := by
  let c : Label := fun _ ↦ false
  let b : A → Record L := fun _ ↦ base c
  let ρ (n : ℕ) := w.getD n b
  have hm (n) : ρ n ∈ b :: v := by
    by_cases hn : n < w.length
    · simp only [ρ, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hn, Option.getD_some]
      exact List.mem_cons_of_mem _ (hw (List.getElem_mem hn))
    simp [ρ, List.getD_eq_getElem?_getD, hn]
  apply Reads.remove_name c (fun _ ↦ base_lt_mark _ _)
  apply (read_realize (a := a) hf φ hm).congr
  intro i
  apply Iff.of_eq
  apply congrArg (Realize _ φ)
  funext n
  by_cases hn : n < w.length
  · simp [environment, ρ, envOfList, values, List.getD_eq_getElem?_getD, hn]
  simp [environment, ρ, envOfList, values, List.getD_eq_getElem?_getD, hn, b, hf.base_row]

end TopologyByExample.Approachability
