/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosNormal
public import TopologyByExample.Spaces.NyikosSeparable

/-!
# Horizontal traces of open sets in the Nyikos space

An open set has a countable or co-countable trace in each horizontal row.
If its trace is countable in one row, all its points at that height or above
are confined to a bounded initial strip. The first such row therefore splits
the open set into a countable part and a co-countable part of a finite-height
strip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- Every full horizontal row is uncountable. -/
theorem not_countable_row (k : ℕ) : ¬ {x : BlockSpace E G | x.2.2 = k}.Countable := by
  intro hc
  obtain ⟨b, hb⟩ := exists_bound_of_countable (hc.image (fun x ↦ (physicalEquiv x).1))
  have h := hb ⟨rowPoint E G k b, rowPoint_height E G k b,
    congrArg Prod.fst (physicalEquiv_rowPoint E G k b)⟩
  exact lt_irrefl b h

/-- An uncountable complementary row forces the open upper part to be bounded. -/
theorem bounded_upper_part_of_uncountable_compl_row {U : Set (BlockSpace E G)}
    (hU : IsOpen U) (k : ℕ) (hc : ¬ {x | x ∉ U ∧ x.2.2 = k}.Countable) :
    ∃ a : OmegaOne, ∀ x ∈ U, k ≤ x.2.2 → (physicalEquiv x).1 < blockCoordinate a 0 := by
  obtain ⟨a, _, ha⟩ := uncountable_row_closure E G
    {x | x ∉ U ∧ x.2.2 = k} k (fun _ hx ↦ hx.2) hc
  refine ⟨a, fun x hx hk ↦ ?_⟩
  by_contra hn
  have hxc : x ∈ closure {x | x ∉ U ∧ x.2.2 = k} := ha ⟨le_of_not_gt hn, hk⟩
  have hs : {x : BlockSpace E G | x ∉ U ∧ x.2.2 = k} ⊆ Uᶜ := fun _ hx ↦ hx.1
  exact (closure_minimal hs hU.isClosed_compl hxc) hx

/-- Each horizontal trace of an open set is countable or co-countable. -/
theorem open_row_dichotomy {U : Set (BlockSpace E G)} (hU : IsOpen U) (k : ℕ) :
    {x | x ∈ U ∧ x.2.2 = k}.Countable ∨ {x | x ∉ U ∧ x.2.2 = k}.Countable := by
  by_cases hc : {x : BlockSpace E G | x ∉ U ∧ x.2.2 = k}.Countable
  · exact Or.inr hc
  · obtain ⟨a, ha⟩ := bounded_upper_part_of_uncountable_compl_row E G hU k hc
    exact Or.inl (countable_of_bounded E G (blockCoordinate a 0)
      (fun x hx ↦ ha x hx.1 hx.2.ge))

/-- A countable open row has an uncountable complementary row. -/
theorem uncountable_compl_row_of_countable {U : Set (BlockSpace E G)} (k : ℕ)
    (hc : {x | x ∈ U ∧ x.2.2 = k}.Countable) :
    ¬ {x | x ∉ U ∧ x.2.2 = k}.Countable := by
  intro hn
  apply not_countable_row E G k
  apply (hc.union hn).mono
  intro x hx
  by_cases hxu : x ∈ U
  · exact Or.inl ⟨hxu, hx⟩
  · exact Or.inr ⟨hxu, hx⟩

/-- If every row trace is uncountable, the open set has countable complement. -/
theorem countable_compl_of_uncountable_rows {U : Set (BlockSpace E G)} (hU : IsOpen U)
    (h : ∀ k, ¬ {x | x ∈ U ∧ x.2.2 = k}.Countable) : Uᶜ.Countable := by
  have hc (k : ℕ) : {x : BlockSpace E G | x ∉ U ∧ x.2.2 = k}.Countable :=
    (open_row_dichotomy E G hU k).resolve_left (h k)
  apply (countable_iUnion hc).mono
  exact fun x hx ↦ mem_iUnion.2 ⟨x.2.2, hx, rfl⟩

/-- Below the first countable row, the omitted points form a countable set. -/
theorem countable_compl_below_first {U : Set (BlockSpace E G)} (hU : IsOpen U) (k : ℕ)
    (h : ∀ j < k, ¬ {x | x ∈ U ∧ x.2.2 = j}.Countable) :
    {x : BlockSpace E G | x ∉ U ∧ x.2.2 < k}.Countable := by
  have hc (j : Fin k) : {x : BlockSpace E G | x ∉ U ∧ x.2.2 = j.val}.Countable :=
    (open_row_dichotomy E G hU j.val).resolve_left (h j.val j.isLt)
  apply (countable_iUnion hc).mono
  exact fun x hx ↦ mem_iUnion.2 ⟨⟨x.2.2, hx.2⟩, hx.1, rfl⟩

/-- A G record captures all points of an open set above its first countable row. -/
theorem exists_g_cover_upper {U : Set (BlockSpace E G)} (hU : IsOpen U) (k : ℕ)
    (hc : {x | x ∈ U ∧ x.2.2 = k}.Countable) :
    ∃ a : OmegaOne, ∀ x ∈ U, k ≤ x.2.2 →
      x ∈ ((stageFamily E G a).record (gIndex k)).carrier := by
  obtain ⟨a, ha⟩ := bounded_upper_part_of_uncountable_compl_row E G hU k
    (uncountable_compl_row_of_countable E G k hc)
  refine ⟨a, fun x hx hk ↦ ?_⟩
  have hxa : x.1 < a := (blockCoordinate_lt_start_iff x.1 a x.2.1).1 (ha x hx hk)
  exact (stageFamily_good E G a).g_contains k ⟨x, hxa⟩ hk

/-- The complement of a G record is open within the corresponding finite-height strip. -/
theorem isOpen_height_sdiff_g (a : OmegaOne) (k : ℕ) :
    IsOpen {x : BlockSpace E G | x.2.2 < k ∧
      x ∉ ((stageFamily E G a).record (gIndex k)).carrier} := by
  have hc := (global_record_valid E G a (gIndex k)).closed
  rw [(stageFamily_good E G a).g_cut k] at hc
  exact hc

end TopologyByExample.NyikosDowker
