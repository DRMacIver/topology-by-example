/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestHull
public import TopologyByExample.Spaces.FiniteTestCuts

/-!
# Countably many tests suffice for each cut

If a collection of finite prescriptions separates the two sides of a cut,
restricting every prescription to the same countable set of tests still
works, provided the columns have countable ranges.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set

variable (D : Data)

open Space

/-- The side of each tip is determined by finitely many of the indicated tests. -/
def Traces (A : Set D.Y) (L : Set D.I) : Prop :=
  ∀ x, ∃ J : Finset D.I, ↑J ⊆ L ∧ ∀ z,
    (∀ i ∈ J, D.label i x = D.label i z) → (x ∈ A ↔ z ∈ A)

variable {D} {A : Set D.Y}

theorem SmallColumns.reduce (hc : D.SmallColumns) {h : D.Y → Finset D.I}
    (hd : ∀ x ∈ A, ∀ z ∉ A, D.Conflict x z (h x) (h z)) :
    ∃ L : Set D.I, L.Countable ∧ ∀ x ∈ A, ∀ z ∉ A,
      ∃ i ∈ L, i ∈ h x ∧ i ∈ h z ∧ D.label i x ≠ D.label i z := by
  obtain ⟨L, hl, he⟩ := hc.hull h A
  refine ⟨L, hl, fun x hx z hz ↦ ?_⟩
  by_contra hn
  let J := (↑(h z) : Set D.I) ∩ L
  have hj : J.Finite := (h z).finite_toSet.inter_of_left _
  obtain ⟨y, hy, hs, hu⟩ := he J hj inter_subset_right z x hx
    fun i hi hg ↦ Classical.byContradiction fun hn' ↦ hn ⟨i, hi.2, hg, hi.1, hn'⟩
  obtain ⟨i, hi, hi', hne⟩ := hd y hy z hz
  exact hne (hu i ⟨hi', hs hi⟩ hi)

theorem SmallColumns.traces (hc : D.SmallColumns) (ha : D.LocalCut A) :
    ∃ L : Set D.I, L.Countable ∧ D.Traces A L := by
  classical
  obtain ⟨h, hh⟩ := ha
  obtain ⟨L, hl, he⟩ := hc.reduce hh
  refine ⟨L, hl, fun x ↦ ⟨(h x).filter (· ∈ L), fun _ hi ↦
    (Finset.mem_filter.mp hi).2, fun z hz ↦ ?_⟩⟩
  constructor
  · intro hx
    by_contra hn
    obtain ⟨i, hi, hj, _, hne⟩ := he x hx z hn
    exact hne (hz i (Finset.mem_filter.mpr ⟨hj, hi⟩))
  intro hz'
  by_contra hn
  obtain ⟨i, hi, _, hj, hne⟩ := he z hz' x hn
  exact hne (hz i (Finset.mem_filter.mpr ⟨hj, hi⟩)).symm

end TopologyByExample.FiniteTests.Data
