/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialSegmentRows
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Metacompactness
import Mathlib.Tactic.TypeStar

/-!
# Covers that truncate one row

To test compactness on row i, cover the space by cutting the row
at successively larger positions. No finite part of the cover suffices
even for a set containing that entire row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.InitialSegmentRows

/-- Distinct points are distinguished by cuts. -/
theorem t0 : T0Space Space := by
  refine (t0Space_iff_inseparable Space).mpr ?_
  rintro ⟨i, j⟩ ⟨k, l⟩ h
  have e : i = k := by
    by_contra he
    have ht := (h.mem_open_iff (open_cut k 0)).mp (fun e ↦ (he e).elim)
    exact Nat.not_lt_zero _ (ht rfl)
  subst k
  have h₁ : l < j+1 := (h.mem_open_iff (open_cut i (j+1))).mp
    (fun _ ↦ Nat.lt_succ_self j) rfl
  have h₂ : j < l+1 := (h.mem_open_iff (open_cut i (l+1))).mpr
    (fun _ ↦ Nat.lt_succ_self l) rfl
  rw [Nat.le_antisymm (Nat.le_of_lt_succ h₂) (Nat.le_of_lt_succ h₁)]

/-- Two nonempty open sets contain a common row. -/
theorem hyperconnected : PreirreducibleSpace Space where
  isPreirreducible_univ _ _ hu hv hn hm := by
    obtain ⟨n, h⟩ := hu.2 (hn.mono inter_subset_right)
    obtain ⟨m, h'⟩ := hv.2 (hm.mono inter_subset_right)
    exact ⟨⟨max n m, 0⟩, trivial, h _ (le_max_left _ _) _, h' _ (le_max_right _ _) _⟩

/-- The cuts on one row cover the space. -/
theorem cover_cuts (i : ℕ) : ⋃₀ range (cut i) = univ :=
  eq_univ_of_forall fun x ↦ mem_sUnion.mpr
    ⟨_, mem_range_self (x.col+1), fun _ ↦ Nat.lt_succ_self x.col⟩

/-- A finite family refining the cuts misses a point of the given row. -/
theorem misses {i : ℕ} {F : Set (Set Space)} (hf : F.Finite)
    (hr : ∀ V ∈ F, ∃ m, V ⊆ cut i m) : ∃ j : ℕ, (⟨i, j⟩ : Space) ∉ ⋃₀ F := by
  choose! m hm using hr
  obtain ⟨j, hj⟩ := (hf.image m).bddAbove
  refine ⟨j, fun he ↦ ?_⟩
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp he
  exact Nat.not_lt_of_ge (hj (mem_image_of_mem m hv)) (hm V hv hx rfl)

/-- No open neighbourhood lies way below the whole space. -/
theorem not_coreCompact : ¬ CoreCompactSpace Space := by
  intro h
  obtain ⟨V, hv, hx, -, hw⟩ :=
    h.exists_wayBelowOpen univ isOpen_univ ⟨0, 0⟩ (mem_univ _)
  obtain ⟨i, hi⟩ := hv.2 ⟨_, hx⟩
  obtain ⟨F, hs, hf, hcov⟩ := hw (range (cut i))
    (forall_mem_range.mpr (open_cut i)) (cover_cuts i).ge
  obtain ⟨j, hj⟩ := misses (i := i) hf fun W hw ↦ by
    obtain ⟨m, rfl⟩ := hs hw
    exact ⟨m, subset_rfl⟩
  exact hj (hcov (hi i le_rfl j))

/-- A point-finite refinement could use only finitely many members to cover row zero. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Space := by
  intro h
  obtain ⟨V, ho, hc, hp, hr⟩ := h.pointFinite_refinement (range (cut 0))
    (countable_range _) (forall_mem_range.mpr (open_cut 0)) (cover_cuts 0)
  let z : Space := ⟨0, 0⟩
  obtain ⟨j, hj⟩ := misses (i := 0) ((hp z).image Subtype.val) fun W hw ↦ by
    obtain ⟨A, _, rfl⟩ := hw
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := hr _ A.property
    exact ⟨m, hm⟩
  obtain ⟨W, hw, hx⟩ := mem_sUnion.mp (hc.ge (mem_univ (⟨0, j⟩ : Space)))
  exact hj (mem_sUnion.mpr ⟨W, ⟨⟨W, hw⟩, (ho W hw).1 _ _ _ (Nat.zero_le _) hx, rfl⟩, hx⟩)

end TopologyByExample.InitialSegmentRows
