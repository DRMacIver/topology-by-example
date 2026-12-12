/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Convergent rows with a common tail of cells

Every neighbourhood contains all the ordinary points of sufficiently late
rows. At a row end it also contains the ends of late rows and a tail of
the row itself. Compactness can be tested one row at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ConvergentRows

/-- A grid with one extra point at the end of each row. -/
inductive Point
  | cell (i j : ℕ)
  | tip (i : ℕ)


open Point

instance : Nontrivial Point := ⟨tip 0, tip 1, by simp⟩

instance : Countable Point :=
  (show Function.Injective (fun x : Point ↦ match x with
    | cell i j => (i, some j)
    | tip i => (i, none)) by
      intro x y
      cases x <;> cases y <;> simp).countable

/-- The neighbourhood of index n at x. -/
def hood (x : Point) (n : ℕ) : Set Point :=
  {y | y = x ∨ (∃ i j, n ≤ i ∧ y = cell i j) ∨
    ∃ i, x = tip i ∧ ((∃ k, n ≤ k ∧ y = tip k) ∨ (∃ j, n ≤ j ∧ y = cell i j))}

private theorem mono (x : Point) {n m : ℕ} (h : n ≤ m) : hood x m ⊆ hood x n := by
  unfold hood
  simp only [subset_def, mem_ofPred_eq]
  grind

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ n, hood x n ⊆ U
  isOpen_univ x _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨n, hn⟩ := hu x hx.1
    obtain ⟨m, hm⟩ := hv x hx.2
    exact ⟨max n m, subset_inter ((mono x (le_max_left _ _)).trans hn)
      ((mono x (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨n, hn⟩ := h U hu x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

private theorem basic (x : Point) (n : ℕ) : IsOpen (hood x n) := by
  intro y hy
  refine ⟨n, ?_⟩
  intro z hz
  rcases hz with rfl | h | ⟨i, rfl, h⟩
  · exact hy
  · exact Or.inr (Or.inl h)
  rcases hy with rfl | ⟨a, b, _, he⟩ | ⟨j, rfl, ⟨k, hk, he⟩ | ⟨k, _, he⟩⟩
  · exact Or.inr (Or.inr ⟨i, rfl, h⟩)
  · contradiction
  · cases he
    rcases h with h | ⟨b, _, rfl⟩
    · exact Or.inr (Or.inr ⟨j, rfl, Or.inl h⟩)
    exact Or.inr (Or.inl ⟨i, b, hk, rfl⟩)
  · contradiction

instance : SecondCountableTopology Point := by
  refine IsTopologicalBasis.secondCountableTopology ?_
    (countable_range fun p : Point × ℕ ↦ hood p.1 p.2)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨p, rfl⟩
    exact basic _ _
  intro x U hx hu
  obtain ⟨n, hn⟩ := hu x hx
  exact ⟨_, ⟨(x, n), rfl⟩, Or.inl rfl, hn⟩

instance : T1Space Point where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro y hy
    change y ≠ x at hy
    cases x with
    | cell i j =>
      refine ⟨i+j+1, ?_⟩
      rintro z hz (rfl : z = _)
      simp [hood] at hz
      grind
    | tip i =>
      refine ⟨i+1, ?_⟩
      rintro z hz (rfl : z = _)
      simp [hood] at hz
      grind

instance : PreirreducibleSpace Point where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn⟩ := hu x hx
    obtain ⟨m, hm⟩ := hv y hy
    exact ⟨cell (max n m) 0, trivial, hn (Or.inr (Or.inl ⟨_, _, le_max_left _ _, rfl⟩)),
      hm (Or.inr (Or.inl ⟨_, _, le_max_right _ _, rfl⟩))⟩

private theorem compact_at {K : Set Point} {x : Point} (hx : x ∈ K)
    (h : ∀ n, ∃ S ⊆ K, IsCompact S ∧ K \ hood x n ⊆ S) : IsCompact K := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨n, hn⟩ := ho i x hi
  obtain ⟨S, hs, hk, he⟩ := h n
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover _ ho (hs.trans hc)
  refine ⟨insert i F, fun y hy ↦ ?_⟩
  by_cases h' : y ∈ hood x n
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hn h'⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hf (he ⟨hy, h'⟩))
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

private theorem compact_tips (K : Set Point) : IsCompact (K ∩ range tip) := by
  rcases (K ∩ range tip).eq_empty_or_nonempty with h | ⟨_, hx, i, rfl⟩
  · exact h.symm ▸ isCompact_empty
  refine compact_at (show tip i ∈ K ∩ range tip from ⟨hx, mem_range_self i⟩) fun n ↦
    ⟨_, inter_subset_left, (((finite_lt_nat n).image tip).inter_of_right _).isCompact, ?_⟩
  rintro _ ⟨⟨hy, j, rfl⟩, h⟩
  exact ⟨⟨hy, mem_range_self j⟩, j, lt_of_not_ge fun hj ↦
    h (Or.inr (Or.inr ⟨i, rfl, Or.inl ⟨j, hj, rfl⟩⟩)), rfl⟩

private def row (K : Set Point) (i : ℕ) := K ∩ insert (tip i) (range (cell i))

private theorem compact_row {K : Set Point} (i : ℕ)
    (h : tip i ∉ K → {j | cell i j ∈ K}.Finite) : IsCompact (row K i) := by
  by_cases ha : tip i ∈ K
  · refine compact_at (show tip i ∈ row K i from ⟨ha, Or.inl rfl⟩) fun n ↦
      ⟨_, inter_subset_left, (((finite_lt_nat n).image (cell i)).inter_of_right _).isCompact, ?_⟩
    rintro y ⟨hy, hn⟩
    refine ⟨hy, ?_⟩
    rcases hy.2 with rfl | ⟨j, rfl⟩
    · exact (hn (Or.inl rfl)).elim
    exact ⟨j, lt_of_not_ge fun hj ↦ hn (Or.inr (Or.inr ⟨i, rfl, Or.inr ⟨j, hj, rfl⟩⟩)), rfl⟩
  apply Set.Finite.isCompact
  apply ((h ha).image (cell i)).subset
  rintro y ⟨hy, rfl | ⟨j, rfl⟩⟩
  · exact (ha hy).elim
  exact ⟨j, hy, rfl⟩

/-- A set is compact precisely when each infinite row trace has its tip. -/
theorem compact_iff (K : Set Point) :
    IsCompact K ↔ ∀ i, tip i ∉ K → {j | cell i j ∈ K}.Finite := by
  constructor
  · intro hk i hi
    let U (n : ℕ) := {x : Point | x ≠ tip i ∧ ∀ j, x = cell i j → j ≤ n}
    have ho (n : ℕ) : IsOpen (U n) := by
      intro x hx
      refine ⟨i+1, fun y hy ↦ ?_⟩
      simp only [U, hood, mem_ofPred_eq] at *
      grind
    have hc : K ⊆ ⋃ n, U n := by
      intro x hx
      have hn : x ≠ tip i := fun e ↦ hi (e ▸ hx)
      cases x with
      | cell a b => exact mem_iUnion.mpr ⟨b, hn, by simp⟩
      | tip a => exact mem_iUnion.mpr ⟨0, hn, by simp⟩
    obtain ⟨n, hn⟩ := hk.elim_directed_cover U ho hc (by
      intro a b
      exact ⟨max a b, fun x h ↦ ⟨h.1, fun j hj ↦ (h.2 j hj).trans (le_max_left _ _)⟩,
        fun x h ↦ ⟨h.1, fun j hj ↦ (h.2 j hj).trans (le_max_right _ _)⟩⟩)
    exact (finite_le_nat n).subset fun j hj ↦ (hn hj).2 j rfl
  intro h
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine compact_at hx fun n ↦ ⟨(K ∩ range tip) ∪ ⋃ i ∈ Set.Iio n, row K i,
    union_subset inter_subset_left (iUnion₂_subset fun _ _ ↦ inter_subset_left),
    (compact_tips K).union ((finite_lt_nat n).isCompact_biUnion
      (fun i _ ↦ compact_row i (h i))), ?_⟩
  rintro y ⟨hy, hn⟩
  cases y with
  | tip i => exact Or.inl ⟨hy, mem_range_self i⟩
  | cell i j =>
    exact Or.inr (mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun hi ↦ hn
      (Or.inr (Or.inl ⟨i, j, hi, rfl⟩)), hy, Or.inr (mem_range_self j)⟩)

instance : CompactSpace Point :=
  ⟨(compact_iff _).mpr fun _ h ↦ (h (mem_univ _)).elim⟩

instance : CoherentSpace Point where
  isCompact_inter K L hk _ hl _ := by
    apply (compact_iff _).mpr
    intro i h
    by_cases hi : tip i ∈ K
    · exact ((compact_iff _).mp hl i fun hi' ↦ h ⟨hi, hi'⟩).subset fun _ hx ↦ hx.2
    exact ((compact_iff _).mp hk i hi).subset fun _ hx ↦ hx.1

/-- An open set of cells cannot contain a compact neighbourhood of a cell. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace Point := by
  intro h
  let U := {x : Point | ∃ i j, x = cell i j}
  have ho : IsOpen U := by
    rintro _ ⟨i, j, rfl⟩
    refine ⟨0, ?_⟩
    rintro y (rfl | ⟨k, l, _, rfl⟩ | ⟨k, he, _⟩)
    · exact ⟨i, j, rfl⟩
    · exact ⟨k, l, rfl⟩
    · contradiction
  obtain ⟨K, hk, hn, hs⟩ := exists_compact_subset ho (show cell 0 0 ∈ U from ⟨0, 0, rfl⟩)
  obtain ⟨V, hv, hv', hx⟩ := mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hn)
  obtain ⟨n, hm⟩ := hv' _ hx
  have hf := (compact_iff K).mp hk n (by
    intro h
    obtain ⟨i, j, e⟩ := hs h
    contradiction)
  exact Set.infinite_univ (hf.subset fun j _ ↦ hv (hm (Or.inr (Or.inl ⟨n, j, le_rfl, rfl⟩))))

end TopologyByExample.ConvergentRows
