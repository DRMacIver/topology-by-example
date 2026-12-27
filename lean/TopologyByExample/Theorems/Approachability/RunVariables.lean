/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.BoundedRuns

/-!
# Reading a computation in a variable context

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

namespace Sketch

variable {T A : Type} [LinearOrder T] {D : ℕ → Query}
    {u v w z p : List (A → T)}

omit [LinearOrder T] in
theorem select_sub (l : List ℕ) (hv : v ⊆ u) : select l v ⊆ u := by
  intro x hx
  obtain ⟨_, _, he⟩ := List.mem_filterMap.mp hx
  exact hv (List.mem_of_getElem? he)

omit [LinearOrder T] in
theorem take_sub (n : ℕ) (hv : v ⊆ u) : v.take n ⊆ u := fun _ hx ↦ hv (List.mem_of_mem_take hx)

omit [LinearOrder T] in
theorem drop_sub (n : ℕ) (hv : v ⊆ u) : v.drop n ⊆ u := fun _ hx ↦ hv (List.mem_of_mem_drop hx)

omit [LinearOrder T] in
@[simp] theorem values_take (n : ℕ) (i : A) : values (v.take n) i = (values v i).take n :=
  (List.map_take ..)

omit [LinearOrder T] in
@[simp] theorem values_drop (n : ℕ) (i : A) : values (v.drop n) i = (values v i).drop n :=
  (List.map_drop ..)

variable {M : A → Frame T}

theorem read_single (i : ℕ) (hv : v ⊆ u) (hw : w ⊆ u) :
    Reads M u (fun a ↦ single i (values v a) (values w a)) := by
  apply ((read_const (M := M) (w.length = 1)).and
    (read_word_eq hw (select_sub [i] hv))).congr
  intro a
  simp [single, values, select_map]

theorem read_step (j k n i : ℕ) (hz : z ⊆ u) (hw : w ⊆ u) :
    Reads M u (fun a ↦ ∃ r : List T, r.length = n ∧ Inside (M a).carrier r ∧
      First (M a) (D j) k (values z a) r ∧ single i r (values w a)) := by
  apply read_exs n (R := fun a r ↦ First (M a) (D j) k (values z a) r ∧
    single i r (values w a))
  intro B f t r e hr _ hi
  exact ((read_first (M := M ∘ f) (D j) k (e.sub hz) hr hi).and
    (read_single i hr (e.sub hw))).congr fun _ ↦ by simp only [values_map]; rfl

end Sketch

end TopologyByExample.Approachability
