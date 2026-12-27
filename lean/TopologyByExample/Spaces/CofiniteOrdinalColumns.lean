/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteOrdinalColumns.Rigid
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Compactness
import Mathlib.Tactic.TypeStar

/-!
# Neighbourhoods and sequences in the cofinite ordinal columns

The tails are a countable π-base. Splitting the columns into even
and odd indices yields two disjoint dense Gδ sets. Every sequence
has a convergent subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteOrdinalColumns

/-- The tails, starting at each natural number. -/
def region (n : ℕ) : Set Space := {x | n ≤ x.col}

/-- Tails are open. -/
theorem open_region (n : ℕ) : IsOpen (region n) :=
  ⟨fun x hx _ hy _ ↦ (show n ≤ x.col from hx).trans hy.ge, fun _ ↦ ⟨n, fun _ h ↦ h⟩⟩

/-- The tails form a countable π-base. -/
theorem countablePiWeight : CountablePiWeight Space := by
  refine ⟨_, ⟨?_, ?_⟩, countable_range region⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_region n, last n ⊥, show n ≤ n from le_rfl⟩
  intro U ho hn
  obtain ⟨n, hm⟩ := tail ho hn
  exact ⟨region n, mem_range_self _, fun x hx ↦ hm x hx⟩

/-- Any two tails meet. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  refine (preirreducibleSpace_iff_open_dense _).mpr fun U ho hn ↦
    dense_iff_inter_open.mpr fun V hv hw ↦ ?_
  obtain ⟨n, hm⟩ := tail ho hn
  obtain ⟨m, hp⟩ := tail hv hw
  exact ⟨last (max m n) ⊥, hp _ (le_max_left m n), hm _ (le_max_right m n)⟩

private def basic (x : Space) (n : ℕ) : Set Space :=
  {y | (y.col = x.col ∧ y.rank ≤ x.rank) ∨ n ≤ y.col}

private theorem basic_open (x : Space) (n : ℕ) : IsOpen (basic x n) := by
  refine ⟨?_, fun _ ↦ ⟨n, fun _ h ↦ Or.inr h⟩⟩
  intro y hy z hz h
  rcases hy with ⟨he, hr⟩ | hy
  · exact Or.inl ⟨hz.trans he, h.trans hr⟩
  exact Or.inr (hy.trans hz.ge)

private theorem nhds_basis (x : Space) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun U ↦ ?_⟩
  constructor
  · intro h
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
    obtain ⟨n, hn⟩ := tail ho ⟨_, hx⟩
    refine ⟨n, trivial, fun y hy ↦ hv ?_⟩
    rcases hy with ⟨he, hr⟩ | hy
    · exact ho.1 x hx y he hr
    exact hn y hy
  rintro ⟨n, -, hn⟩
  exact mem_nhds_iff.mpr ⟨_, hn, basic_open x n, Or.inl ⟨rfl, le_rfl⟩⟩

/-- An initial segment in one's own column and a tail of whole columns suffice. -/
theorem firstCountable : FirstCountableTopology Space :=
  ⟨fun x ↦ (nhds_basis x).isCountablyGenerated⟩

private def omitParity (i : ℕ) : Set Space :=
  ⋂ n : ℕ, {x : Space | x.col = 2 * n + i}ᶜ

private theorem isGdelta_omitParity (i : ℕ) : IsGδ (omitParity i) :=
  isGδ_iff_eq_iInter_nat.mpr ⟨_, fun _ ↦ (closed_column _).isOpen_compl, rfl⟩

private theorem dense_omitParity (i : ℕ) : Dense (omitParity i) := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨m, hm⟩ := tail ho hn
  refine ⟨last (2 * m + i + 1) ⊥, hm _ (show m ≤ 2 * m + i + 1 by omega), ?_⟩
  exact mem_iInter.mpr fun n ↦ show 2 * m + i + 1 ≠ 2 * n + i by omega

/-- Even and odd columns give disjoint dense Gδ sets. -/
theorem not_weaklyVolterra : ¬ WeaklyVolterraSpace Space := by
  intro h
  obtain ⟨x, he, ho⟩ := h _ _ (dense_omitParity 0) (isGdelta_omitParity 0)
    (dense_omitParity 1) (isGdelta_omitParity 1)
  have h0 : x.col ≠ 2 * (x.col / 2) + 0 := mem_iInter.mp he (x.col / 2)
  have h1 : x.col ≠ 2 * (x.col / 2) + 1 := mem_iInter.mp ho (x.col / 2)
  omega

/-- Each sequence either visits one column infinitely often or eventually leaves every
finite set of columns. -/
theorem sequentiallyCompact : SeqCompactSpace Space := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases h : ∃ n, {m | (u m).col = n}.Infinite
  · obtain ⟨n, hn⟩ := h
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      (countable_range (fun m ↦ (ofLex (u m).rank).2))
    refine ⟨last n b, mem_univ _, exists_strictMono_tendsto_of_finite hn ?_⟩
    intro U ho hx
    refine finite_empty.subset ?_
    rintro m ⟨hm, hm'⟩
    change (u m).col = n at hm
    exact hm' (ho.1 _ hx _ hm (Prod.Lex.le_iff'.mpr
      ⟨(u m).bound.trans hm.le, fun _ ↦ hb (mem_range_self _)⟩))
  have hf (n : ℕ) : {m | (u m).col = n}.Finite := not_not.mp (not_exists.mp h n)
  refine ⟨last 0 ⊥, mem_univ _, exists_strictMono_tendsto_of_finite infinite_univ ?_⟩
  intro U ho hx
  obtain ⟨n, hn⟩ := tail ho ⟨_, hx⟩
  refine ((finite_Iio n).biUnion (fun i _ ↦ hf i)).subset ?_
  rintro m ⟨-, hm⟩
  exact mem_iUnion₂.mpr ⟨(u m).col, lt_of_not_ge (fun h ↦ hm (hn _ h)), rfl⟩

end TopologyByExample.CofiniteOrdinalColumns
