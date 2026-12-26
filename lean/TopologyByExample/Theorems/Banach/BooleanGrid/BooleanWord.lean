/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.BooleanNorm
public import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
import TopologyByExample.Theorems.Banach.ChainSpace.GridZip
import Mathlib.Data.List.Nodup

/-!
# Two permutations with distinct limits in the Boolean grid group

Take one letter from each of the prescribed rows of a grid, with strictly
increasing column indices. In increasing row order all such words lie near
the marker, by the marked chain generators. In decreasing row order they
all lie near zero, by the unmarked antichain generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Multiplicative
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach.BooleanGrid

/-- A sequence in each row of the grid at level m. -/
def letter (m i n : ℕ) : Multiplicative Carrier := ofAdd (atom m (i, n))

/-- The list of rows used at level m. -/
def rows (m : ℕ) : List ℕ := List.range ((m + 1) ^ 2)

theorem wordProd_letter (m : ℕ) (l : List ℕ) {ns : List ℕ} (hn : ns.Pairwise (· < ·)) :
    (wordProd (l.map (letter m)) ns).toAdd = ∑ p ∈ (l.zip ns).toFinset, atom m p := by
  induction l generalizing ns with
  | nil =>
    change (0 : Carrier) = _
    simp
  | cons i l ih =>
    cases ns with
    | nil =>
      change (0 : Carrier) = _
      simp
    | cons j ns =>
      have hne : (i, j) ∉ (l.zip ns).toFinset := fun h ↦ lt_irrefl j
        (List.rel_of_pairwise_cons hn (List.of_mem_zip (List.mem_toFinset.mp h)).2)
      rw [List.map_cons, wordProd_cons_cons, List.zip_cons_cons, List.toFinset_cons, toAdd_mul,
        ih hn.of_cons, Finset.sum_insert hne]
      rfl

private theorem full_zip {m : ℕ} {ns : List ℕ} (hn : ns.length = (rows m).length)
    (i : ℕ) (hi : i < (m + 1) ^ 2) :
    ∃! j, (i, j) ∈ ((rows m).zip ns).toFinset := by
  have he : ((rows m).zip ns).map Prod.fst = rows m := List.map_fst_zip hn.ge
  have hnd : (((rows m).zip ns).map Prod.fst).Nodup := by rw [he]; exact List.nodup_range
  have hm : i ∈ ((rows m).zip ns).map Prod.fst := by rw [he]; exact List.mem_range.mpr hi
  obtain ⟨⟨a, b⟩, hab, rfl⟩ := List.mem_map.mp hm
  refine ⟨b, List.mem_toFinset.mpr hab, fun j hj ↦ ?_⟩
  exact congrArg Prod.snd (List.inj_on_of_nodup_map hnd (List.mem_toFinset.mp hj) hab rfl)

/-- Increasing rows give words close to the marker. -/
theorem dist_word_marker {m : ℕ} {ns : List ℕ} (hn : ns.length = (rows m).length)
    (hp : ns.Pairwise (· < ·)) :
    dist (wordProd ((rows m).map (letter m)) ns).toAdd marker ≤ ((m + 1 : ℕ) : ℝ)⁻¹ := by
  let w : Pattern :=
    { level := m
      points := ((rows m).zip ns).toFinset
      marked := true
      chain := fun _ ↦ ChainSpace.isChain_zip List.pairwise_lt_range hp
      full := fun _ ↦ full_zip hn
      antichain := by simp }
  rw [dist_eq_norm, sub_eq_add_neg, neg_eq, wordProd_letter m _ hp, add_comm]
  exact norm_value_le w

/-- Decreasing rows give words close to the identity. -/
theorem dist_reverse_word_zero (m : ℕ) {ns : List ℕ} (hp : ns.Pairwise (· < ·)) :
    dist (wordProd ((rows m).reverse.map (letter m)) ns).toAdd 0 ≤ ((m + 1 : ℕ) : ℝ)⁻¹ := by
  have hr : (rows m).reverse.Pairwise (· > ·) :=
    List.pairwise_reverse.mpr List.pairwise_lt_range
  let w : Pattern :=
    { level := m
      points := ((rows m).reverse.zip ns).toFinset
      marked := false
      chain := by simp
      full := by simp
      antichain := fun _ ↦ ChainSpace.isAntichain_zip hr hp }
  rw [dist_zero_right, wordProd_letter m _ hp]
  simpa only [value, w, cost, Bool.false_eq_true, ite_false, zero_add] using norm_value_le w

end TopologyByExample.Banach.BooleanGrid
