/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic.Choose

/-!
# A weak P-space with two inseparable closed sets, one countable

Give each cell of a grid with countably many rows and uncountably many columns
uncountably many isolated points. Add one endpoint for each column and row.
A column neighbourhood contains a tail of cells in that column, allowing a countable
set of labels to be omitted. A row neighbourhood contains every cell of that row
outside countably many columns.

Each endpoint can avoid a prescribed countable subset of the grid. Yet every
neighbourhood of the row endpoints contains some entire column of grid points,
so meets every neighbourhood of the column endpoints.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SeamGrid

inductive Point
  | cell (i : ℝ) (n : ℕ) (j : ℝ)
  | column (i : ℝ)
  | row (n : ℕ)

open Point

instance : TopologicalSpace Point where
  IsOpen U :=
    (∀ i, column i ∈ U → ∃ (N : ℕ) (E : Set ℝ), E.Countable ∧
      ∀ n j, N ≤ n → j ∉ E → cell i n j ∈ U) ∧
    (∀ n, row n ∈ U → ∃ T : Set ℝ, T.Countable ∧
      ∀ i j, i ∉ T → cell i n j ∈ U)
  isOpen_univ :=
    ⟨fun _ _ ↦ ⟨0, ∅, countable_empty, fun _ _ _ _ ↦ trivial⟩,
     fun _ _ ↦ ⟨∅, countable_empty, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    constructor
    · intro i hi
      obtain ⟨N, E, hE, h⟩ := hu.1 i hi.1
      obtain ⟨M, F, hF, k⟩ := hv.1 i hi.2
      refine ⟨max N M, E ∪ F, hE.union hF, fun n j hn hj ↦ ?_⟩
      exact ⟨h n j (le_trans (le_max_left _ _) hn) (fun e ↦ hj (.inl e)),
             k n j (le_trans (le_max_right _ _) hn) (fun e ↦ hj (.inr e))⟩
    · intro n hn
      obtain ⟨E, hE, h⟩ := hu.2 n hn.1
      obtain ⟨F, hF, k⟩ := hv.2 n hn.2
      exact ⟨E ∪ F, hE.union hF, fun i j hi ↦
        ⟨h i j (fun e ↦ hi (.inl e)), k i j (fun e ↦ hi (.inr e))⟩⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro i ⟨U, hU, hi⟩
      obtain ⟨N, E, hE, he⟩ := (h U hU).1 i hi
      exact ⟨N, E, hE, fun n j hn hj ↦ mem_sUnion_of_mem (he n j hn hj) hU⟩
    · rintro n ⟨U, hU, hn⟩
      obtain ⟨E, hE, he⟩ := (h U hU).2 n hn
      exact ⟨E, hE, fun i j hi ↦ mem_sUnion_of_mem (he i j hi) hU⟩

private theorem closed_countable (s : Set Point) (hs : s.Countable) : IsClosed s := by
  let label : Point → ℝ
    | cell _ _ j => j
    | _ => 0
  let index : Point → ℝ
    | cell i _ _ => i
    | _ => 0
  constructor
  exact ⟨fun i _ ↦ ⟨0, label '' s, hs.image label, fun n j _ hj hx ↦
    hj ⟨cell i n j, hx, rfl⟩⟩,
    fun n _ ↦ ⟨index '' s, hs.image index, fun i j hi hx ↦
      hi ⟨cell i n j, hx, rfl⟩⟩⟩

instance : T1Space Point where
  t1 x := closed_countable _ (countable_singleton x)

private def colSet (i : ℝ) (N : ℕ) (E : Set ℝ) : Set Point :=
  {x | match x with
    | column k => k = i
    | row _ => False
    | cell k n j => k = i ∧ N ≤ n ∧ j ∉ E}

private def rowSet (n : ℕ) (T : Set ℝ) : Set Point :=
  {x | match x with
    | column _ => False
    | row m => m = n
    | cell i m _ => m = n ∧ i ∉ T}

private theorem clopen_colSet (i : ℝ) (N : ℕ) {E : Set ℝ} (he : E.Countable) :
    IsClopen (colSet i N E) := by
  refine ⟨⟨⟨?_, ?_⟩⟩, ⟨?_, ?_⟩⟩
  · exact fun k hk ↦ ⟨0, ∅, countable_empty, fun _ _ _ _ h ↦ hk h.1⟩
  · exact fun _ _ ↦ ⟨{i}, countable_singleton i, fun _ _ hk h ↦ hk h.1⟩
  · exact fun k hk ↦ ⟨N, E, he, fun _ _ hn hj ↦ ⟨hk, hn, hj⟩⟩
  · exact fun _ h ↦ False.elim h

private theorem clopen_rowSet (n : ℕ) {T : Set ℝ} (ht : T.Countable) :
    IsClopen (rowSet n T) := by
  refine ⟨⟨⟨?_, ?_⟩⟩, ⟨?_, ?_⟩⟩
  · refine fun _ _ ↦ ⟨n + 1, ∅, countable_empty, fun m _ hm _ h ↦ ?_⟩
    exact (Nat.ne_of_gt hm) h.1
  · exact fun _ hk ↦ ⟨∅, countable_empty, fun _ _ _ h ↦ hk h.1⟩
  · exact fun _ h ↦ False.elim h
  · exact fun _ hk ↦ ⟨T, ht, fun _ _ hi ↦ ⟨hk, hi⟩⟩

instance : ZeroDimensionalSpace Point := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
    (fun x U hx hu ↦ ?_)
  cases x with
  | cell i n j =>
    refine ⟨{cell i n j}, ⟨isClosed_singleton, ⟨?_, ?_⟩⟩, rfl, singleton_subset_iff.mpr hx⟩
    · intro k h
      cases (show column k = cell i n j from h)
    · intro m h
      cases (show row m = cell i n j from h)
  | column i =>
    obtain ⟨N, E, he, h⟩ := hu.1 i hx
    refine ⟨colSet i N E, clopen_colSet i N he, rfl, ?_⟩
    intro y hk
    cases y with
    | cell k n j => exact (show k = i from hk.1).symm ▸ h n j hk.2.1 hk.2.2
    | column k => exact (show k = i from hk).symm ▸ hx
    | row _ => exact False.elim hk
  | row n =>
    obtain ⟨T, ht, h⟩ := hu.2 n hx
    refine ⟨rowSet n T, clopen_rowSet n ht, rfl, ?_⟩
    intro y hm
    cases y with
    | cell i m j => exact (show m = n from hm.1).symm ▸ h i j hm.2
    | column _ => exact False.elim hm
    | row m => exact (show m = n from hm).symm ▸ hx

private theorem exists_outside {s : Set ℝ} (hs : s.Countable) : ∃ i, i ∉ s :=
  nonempty_compl.mpr (fun h ↦ not_countable_univ (α := ℝ) (h ▸ hs))

private theorem inseparable : ¬ SeparatedNhds (range column) (range row) := by
  rintro ⟨U, V, hu, hv, hU, hV, hd⟩
  choose T ht h using fun n ↦ hv.2 n (hV (mem_range_self n))
  obtain ⟨i, hi⟩ := exists_outside (countable_iUnion ht)
  obtain ⟨N, E, he, k⟩ := hu.1 i (hU (mem_range_self i))
  obtain ⟨j, hj⟩ := exists_outside he
  exact disjoint_left.mp hd (k N j le_rfl hj) (h N i j fun e ↦ hi (mem_iUnion.mpr ⟨N, e⟩))

/-- A Tychonoff weak P-space with a countable set that cannot be separated by open
neighbourhoods from a disjoint closed set. -/
public theorem exists_grid :
    ∃ X : Type, ∃ _ : TopologicalSpace X, T35Space X ∧
      (∀ s : Set X, s.Countable → IsClosed s) ∧
      ∃ A C : Set X, IsClosed A ∧ A.Nonempty ∧ C.Countable ∧ Disjoint A C ∧
        ¬ SeparatedNhds A C := by
  refine ⟨Point, inferInstance, inferInstance, closed_countable, range column, range row,
    ?_, ⟨column 0, mem_range_self _⟩, countable_range _, ?_, inseparable⟩
  · constructor
    refine ⟨fun i h ↦ (h (mem_range_self i)).elim,
      fun _ _ ↦ ⟨∅, countable_empty, fun _ _ _ ↦ ?_⟩⟩
    rintro ⟨_, h⟩
    cases h
  · apply disjoint_left.mpr
    rintro _ ⟨_, rfl⟩ ⟨_, h⟩
    cases h

end TopologyByExample.OpenProblems.Solutions.SeamGrid
