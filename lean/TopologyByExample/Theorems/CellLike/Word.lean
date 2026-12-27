/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Monomials
public import Mathlib.Data.Finset.Sort

/-!
# Ordered square-free products of cochains

Order the factors by an arbitrary linear order on the indices. A
terminal factor allows multiplication by a fixed extension. On
cohomology this realizes multiplication in the commutative ring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I K : Type*} [LinearOrder K] {q n : ℕ} {b : K → Co E}
  {v : K → Co X} {g : K → ℕ} {u : Co E} {w : Co X} {s : Finset K}

/-- Ordered product ending in an arbitrary factor. -/
def word (v : K → Co X) (w : Co X) (s : Finset K) : Co X :=
  (s.sort (· ≤ ·)).foldr (fun i a ↦ cup (v i) a) w

theorem word_empty (v : K → Co X) (w : Co X) : word v w ∅ = w := by
  rw [word, sort_empty, List.foldr_nil]

theorem word_insert (v : K → Co X) (w : Co X) {k : K} (h : ∀ i ∈ s, k < i) :
    word v w (insert k s) = cup (v k) (word v w s) := by
  rw [word, sort_insert _ (fun i hi ↦ (h i hi).le) (fun e ↦ lt_irrefl _ (h k e))]
  rfl

theorem normal_word (hv : ∀ i, Normal (g i) (v i)) (hw : Normal n w) (s : Finset K) :
    Normal ((∑ i ∈ s, g i) + n) (word v w s) := by
  induction s using Finset.induction_on_min with
  | empty => rw [word_empty, sum_empty, zero_add]; exact hw
  | insert k s h ih =>
    rw [word_insert _ _ h, sum_insert (fun e ↦ lt_irrefl _ (h k e)), add_assoc]
    exact (hv k).cup ih

theorem pure_word (hv : ∀ i, Pure (g i) (v i)) (hw : Pure n w) (s : Finset K) :
    Pure ((∑ i ∈ s, g i) + n) (word v w s) := by
  induction s using Finset.induction_on_min with
  | empty => rw [word_empty, sum_empty, zero_add]; exact hw
  | insert k s h ih =>
    rw [word_insert _ _ h, sum_insert (fun e ↦ lt_irrefl _ (h k e)), add_assoc]
    exact (hv k).on_cup ih

theorem trace_word (hv : ∀ i, Trace C (b i) (v i)) (hw : Trace C u w) (s : Finset K) :
    Trace C (word b u s) (word v w s) := by
  induction s using Finset.induction_on_min with
  | empty => rw [word_empty, word_empty]; exact hw
  | insert k s h ih =>
    rw [word_insert _ _ h, word_insert _ _ h]
    exact (hv k).on_cup ih

theorem cycle_word (hv : ∀ i, d (v i) = 0) (hw : d w = 0) (s : Finset K) :
    d (word v w s) = 0 := by
  induction s using Finset.induction_on_min with
  | empty => rwa [word_empty]
  | insert k s h ih =>
    rw [word_insert _ _ h]
    exact cycle_cup (hv k) ih

theorem cl_word (hv : ∀ i, d (v i) = 0) (hw : d w = 0) (s : Finset K) :
    cl (word v w s) = (∏ i ∈ s, cl (v i)) * cl w := by
  induction s using Finset.induction_on_min with
  | empty => rw [word_empty, prod_empty, one_mul]
  | insert k s h ih =>
    rw [word_insert _ _ h, ← H.cl_mul (hv k) (cycle_word hv hw _), ih,
      prod_insert (fun e ↦ lt_irrefl _ (h k e)), mul_assoc]

theorem weight_d_word (hb : ∀ i ∈ s, W f q (d (b i))) (hu : W f q (d u)) :
    W f q (d (word b u s)) := by
  induction s using Finset.induction_on_min with
  | empty => rwa [word_empty]
  | insert k s h ih =>
    rw [word_insert _ _ h, d_cup]
    exact W.add ((hb _ (mem_insert_self _ _)).rel.cup_right _)
      ((ih fun i hi ↦ hb _ (mem_insert_of_mem hi)).rel.cup_left _)

end TopologyByExample.CellLike
