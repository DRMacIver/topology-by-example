/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineWithDoubledRationals
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CocountableIntervalSelection
import Mathlib.Topology.Separation.GDelta

/-!
# The diagonal of the line with doubled rationals

Projecting to the ordinary real line distinguishes points except for countably many
pairs. Each such pair forms a closed singleton, so the diagonal is Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set

namespace TopologyByExample.LineWithDoubledRationals

local notation "L" => LineWithDoubledRationals

/-- There are only countably many pairs of distinct points with the same coordinate. -/
private theorem countable_exceptions :
    {p : L × L | coord' p.1 = coord' p.2 ∧ p.1 ≠ p.2}.Countable := by
  let A := range upper' ∪ range (fun r : ℚ ↦ lower' r)
  have hA : A.Countable := (countable_range _).union (countable_range _)
  have mem (x y : L) (hx : x ∈ Up) (hxy : coord' x = coord' y) : y ∈ A := by
    by_cases hy : y ∈ Up
    · obtain ⟨r, rfl⟩ := eq_upper'_of_mem_Up hy
      exact Or.inl ⟨r, rfl⟩
    obtain ⟨r, rfl⟩ := eq_upper'_of_mem_Up hx
    refine Or.inr ⟨r, ?_⟩
    rw [coord'_upper'] at hxy
    exact (congrArg lower' hxy).trans (eq_lower'_of_notMem_Up hy).symm
  refine (hA.prod hA).mono ?_
  rintro ⟨x, y⟩ ⟨hxy, hne⟩
  by_cases hx : x ∈ Up
  · exact ⟨mem x x hx rfl, mem x y hx hxy⟩
  by_cases hy : y ∈ Up
  · exact ⟨mem y x hy hxy.symm, mem y y hy rfl⟩
  exact (hne ((eq_lower'_of_notMem_Up hx).trans
    ((congrArg lower' hxy).trans (eq_lower'_of_notMem_Up hy).symm))).elim

/-- The line with doubled rationals has a Gδ diagonal. -/
public theorem isGδ_diagonal : IsGδ (diagonal LineWithDoubledRationals) := by
  let := t1Space
  let f (p : L × L) := (coord' p.1, coord' p.2)
  have hf : Continuous f :=
    (continuous_coord'.comp continuous_fst).prodMk (continuous_coord'.comp continuous_snd)
  have hd : IsClosed (diagonal ℝ) := isClosed_diagonal
  have he : diagonal L =
      (f ⁻¹' diagonal ℝ) ∩ {p : L × L | coord' p.1 = coord' p.2 ∧ p.1 ≠ p.2}ᶜ := by
    ext ⟨x, y⟩
    change x = y ↔ coord' x = coord' y ∧ ¬(coord' x = coord' y ∧ x ≠ y)
    exact ⟨by rintro rfl; simp, fun ⟨h, h'⟩ ↦ by_contra fun hn ↦ h' ⟨h, hn⟩⟩
  rw [he]
  exact (hd.isGδ.preimage hf).inter countable_exceptions.isGδ_compl

/-- The line with doubled rationals is not metacompact. -/
public theorem not_metacompactSpace : ¬MetacompactSpace LineWithDoubledRationals := by
  intro h
  exact not_countablyMetacompactSpace inferInstance

/-- A cofinal sequence of compact sets supplies a single selection from each k-cover. -/
public theorem kRothberger : CoverGames.Wins .compact .one .sequence LineWithDoubledRationals := by
  let := hemicompact
  exact (CocountableIntervalSelection.markovKRothberger_of_hemicompact
    (X := LineWithDoubledRationals)).strategic.selection

end TopologyByExample.LineWithDoubledRationals
