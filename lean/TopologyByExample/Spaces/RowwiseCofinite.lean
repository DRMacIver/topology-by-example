/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GenericRows
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Spaces.GenericRows

/-!
# A countable grid with cofinite traces on every row

Removing the generic point from the cofinite rows space leaves a T₁
Fréchet–Urysohn space with a countable k-network. A diagonal choice of
one point per row defeats each proposed countable local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

open GenericRows GenericRows.Space

/-- The compact sets in the hemicompact cover, with all finite deletions,
give a countable k-network on the cofinite rows with a generic point. -/
theorem GenericRows.countableKNetwork : CountableKNetwork GenericRows.Space := by
  obtain ⟨K, hk, hc⟩ := GenericRows.hemicompact.out
  let N (p : ℕ × Finset GenericRows.Space) := K p.1 \ (p.2 : Set GenericRows.Space)
  refine ⟨_, countable_range N, ?_⟩
  intro A ha U hu hs
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨∅, empty_subset _, finite_empty, empty_subset _, by simp⟩
  obtain ⟨n, hn⟩ := hc A ha
  obtain ⟨m, hm⟩ := (GenericRows.compact_iff _).mp (hk n)
  obtain ⟨ht, hf⟩ := hu ⟨x, hs hx⟩
  have he : (K n \ U).Finite := by
    refine ((finite_Iic m).biUnion fun i _ ↦ (hf i).image (pt i)).subset ?_
    rintro (_ | ⟨i, j⟩) ⟨h, h'⟩
    · exact (h' ht).elim
    exact mem_iUnion₂.mpr ⟨i, hm i j h, j, h', rfl⟩
  refine ⟨{N (n, he.toFinset)}, singleton_subset_iff.mpr (mem_range_self _),
    finite_singleton _, ?_, ?_⟩
  · rw [sUnion_singleton]
    exact fun y hy ↦ ⟨hn hy, fun h ↦ (he.mem_toFinset.mp h).2 (hs hy)⟩
  rw [sUnion_singleton]
  exact fun y hy ↦ by_contra fun h ↦ hy.2 (he.mem_toFinset.mpr ⟨hy.1, h⟩)

namespace RowwiseCofinite

/-- The grid obtained by removing the generic point. -/
abbrev Grid := {x : GenericRows.Space // x ≠ tip}

/-- The point in row i at position j. -/
def point (i j : ℕ) : Grid := ⟨pt i j, by simp⟩

instance : Nontrivial Grid :=
  ⟨point 0 0, point 0 1, by simp [point]⟩

private theorem closed_of_rows {A : Set Grid} (h : ∀ i, {j | point i j ∈ A}.Finite) :
    IsClosed A := by
  have hc : IsClosed (Subtype.val '' A) := by
    refine GenericRows.closed_of_finite_rows ?_ fun i ↦ (h i).subset ?_
    · rintro ⟨x, _, hx⟩
      exact x.property hx
    rintro j ⟨x, hx, he⟩
    change point i j ∈ A
    exact (show x = point i j from Subtype.ext he) ▸ hx
  have hp := hc.preimage (continuous_subtypeVal (p := fun x ↦ x ≠ tip))
  rwa [preimage_image_eq A Subtype.val_injective] at hp

/-- Nonempty open sets have cofinite trace on every row. -/
theorem open_iff (U : Set Grid) :
    IsOpen U ↔ (U.Nonempty → ∀ i, {j | point i j ∉ U}.Finite) := by
  constructor
  · rintro ho ⟨x, hx⟩
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
    exact (hw ⟨x.val, hx⟩).2
  intro h
  rcases U.eq_empty_or_nonempty with rfl | hn
  · exact isOpen_empty
  exact isClosed_compl_iff.mp (closed_of_rows (h hn))

/-- A singleton meets each row at most once. -/
theorem t1 : T1Space Grid := by
  constructor
  rintro ⟨_ | ⟨i, j⟩, hx⟩
  · exact (hx rfl).elim
  exact closed_of_rows fun r ↦ (finite_singleton j).subset fun _ h ↦
    (pt.inj (congrArg Subtype.val (mem_singleton_iff.mp h))).2

/-- Two nonempty open sets have cofinite intersection in the first row. -/
theorem hyperconnected : PreirreducibleSpace Grid := by
  apply (preirreducibleSpace_iff_open_dense Grid).mpr
  intro U hu hn x
  refine mem_closure_iff.mpr fun V hv hx ↦ ?_
  obtain ⟨j, hj⟩ := (((open_iff V).mp hv ⟨x, hx⟩ 0).union
    ((open_iff U).mp hu hn 0)).exists_notMem
  exact ⟨point 0 j, by_contra fun h ↦ hj (Or.inl h), by_contra fun h ↦ hj (Or.inr h)⟩

/-- Each subset of a proper closed set is closed. -/
theorem nodec : NodecSpace Grid := by
  intro A ha
  have hn : (closure A)ᶜ.Nonempty := by
    by_contra hn
    have he : closure A = univ := Set.eq_univ_of_forall fun x ↦ by_contra fun h ↦ hn ⟨x, h⟩
    have he' : interior (closure A) = ∅ := ha
    simp [he] at he'
  apply closed_of_rows
  intro i
  exact ((open_iff _).mp isClosed_closure.isOpen_compl hn i).subset
    fun _ h h' ↦ h' (subset_closure h)

/-- Tracing the ambient countable k-network gives one on the grid. -/
theorem countableKNetwork : CountableKNetwork Grid := by
  have := GenericRows.countableKNetwork
  exact CountableKNetwork.of_isInducing (IsInducing.subtypeVal (t := {x | x ≠ tip}))

/-- A subset of the grid is compact exactly when it meets boundedly many rows. -/
theorem compact_iff (K : Set Grid) :
    IsCompact K ↔ ∃ n, ∀ i j, point i j ∈ K → i ≤ n := by
  rw [Subtype.isCompact_iff, GenericRows.compact_iff]
  refine exists_congr fun n ↦ ⟨fun h i j hx ↦ h i j ⟨point i j, hx, rfl⟩, ?_⟩
  rintro h i j ⟨x, hx, he⟩
  exact h i j ((show x = point i j from Subtype.ext he) ▸ hx)

/-- The first finitely many rows form a cofinal family of compact subsets. -/
theorem hemicompact : CompactTests.Hemicompact Grid := by
  let K (n : ℕ) := {x : Grid | ∀ i j, x = point i j → i ≤ n}
  refine ⟨K, fun n ↦ (compact_iff _).mpr ⟨n, fun i j h ↦ h i j rfl⟩, fun A ha ↦ ?_⟩
  obtain ⟨n, hn⟩ := (compact_iff _).mp ha
  exact ⟨n, fun _ hx i j he ↦ hn i j (he ▸ hx)⟩

/-- Every nonempty open set meets rows arbitrarily far out. -/
theorem nowhereLocallyCompact : NowhereLocallyCompactSpace Grid := by
  refine ⟨fun K hk ↦ not_nonempty_iff_eq_empty.mp fun hn ↦ ?_⟩
  obtain ⟨n, he⟩ := (compact_iff _).mp hk
  obtain ⟨j, hj⟩ := ((open_iff _).mp isOpen_interior hn (n + 1)).exists_notMem
  exact Nat.not_succ_le_self n (he _ j (interior_subset (not_not.mp hj)))

/-- Delete a point from the nth proposed π-base member in row n+1. -/
theorem not_countablePiCharacter : ¬ CountablePiCharacter Grid := by
  intro h
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := h.out (point 0 0)
  obtain ⟨b, hB, _⟩ := hr _ isOpen_univ (mem_univ _)
  have : Nonempty B := ⟨⟨b, hB⟩⟩
  have : Countable B := hc.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat B
  have pick (i : ℕ) : ∃ j, point (i + 1) j ∈ (e i).val := by
    obtain ⟨ho, hn⟩ := hb _ (e i).property
    obtain ⟨j, hj⟩ := ((open_iff _).mp ho hn (i + 1)).exists_notMem
    exact ⟨j, not_not.mp hj⟩
  choose f hf using pick
  let A := range (fun i ↦ point (i + 1) (f i))
  have ha : IsClosed A := by
    refine closed_of_rows fun i ↦ (finite_singleton (f (i - 1))).subset ?_
    rintro j ⟨n, he⟩
    obtain ⟨rfl, rfl⟩ := pt.inj (congrArg Subtype.val he)
    simp
  have h0 : point 0 0 ∈ Aᶜ := by
    rintro ⟨i, hi⟩
    exact Nat.succ_ne_zero i (pt.inj (congrArg Subtype.val hi)).1
  obtain ⟨b, hb, hs⟩ := hr _ ha.isOpen_compl h0
  obtain ⟨n, hn⟩ := he ⟨b, hb⟩
  have hm := hf n
  rw [hn] at hm
  exact hs hm (mem_range_self n)

end RowwiseCofinite

end TopologyByExample
