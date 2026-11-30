/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.S5Complete

/-!
# The highlights study under `𝔱 = ℵ₁`

The four open rows of the highlights study are the first countable, separable, countably compact
regular spaces that are not compact (Nyikos's question), split by normality and by the Hausdorff
property. If the tower number `𝔱` is `ℵ₁`, the Franklin–Rajagopalan space is first countable, so
it realises the normal Hausdorff open row `S5.rowA`, and its sum with the two-point indiscrete
space realises the normal non-Hausdorff open row `S5.rowC`. The two non-normal open rows
`S5.rowB` and `S5.rowD` (`S5.nonNormalOpenRows`) are not settled under any hypothesis here. So
under `𝔱 = ℵ₁` the decision procedure is complete on every row except those two (and, without
Vaughan's space, the two rows that need it). The continuum hypothesis implies `𝔱 = ℵ₁`, so the
same holds under it.

Every hypothesis is an explicit argument (`towerNumber = Cardinal.aleph 1`, or
`Cardinal.continuum.{0} = Cardinal.aleph 1` for the continuum hypothesis, and a space realising
Vaughan's row), so the results depend only on the standard axioms.

## Main statements

* `S5.realises_franklinRajagopalan_rowA_of_towerNumber`,
  `S5.realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber`: under
  `𝔱 = ℵ₁`, the Franklin–Rajagopalan space and its sum with the two-point indiscrete space realise
  the two normal open rows;
* `S5.mem_nonNormalOpenRows_iff`: the two remaining rows are the consistent rows that are first
  countable, separable, countably compact and regular, but neither normal nor compact;
* `S5.exists_topCat_realises_iff_consistent_of_towerNumber`: under `𝔱 = ℵ₁`, a row other than the
  two non-normal open rows and the two rows that need Vaughan's space is realised by some
  topological space (in any universe) if and only if it satisfies the twenty clauses;
  `S5.exists_topCat_realises_iff_consistent_of_towerNumber_of_vaughan`: the same given Vaughan's
  space, outside the two non-normal open rows only;
* `S5.ncard_setOf_realisable_mem_of_towerNumber` (118 to 122 rows) and
  `S5.ncard_setOf_realisable_mem_of_towerNumber_of_vaughan` (120 to 122 rows);
* `S5.exists_topCat_realises_iff_consistent_of_ch`,
  `S5.exists_topCat_realises_iff_consistent_of_ch_of_vaughan`: the completeness statements under
  the continuum hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.Slices.S5

universe u

/-! ### The non-normal open rows -/

/-- The two normal open rows, `S5.rowA` and `S5.rowC`. -/
def normalOpenRows : List (Row 11) := [rowA, rowC]

/-- The two non-normal open rows, `S5.rowB` and `S5.rowD`: no example of either is known under
any hypothesis. -/
def nonNormalOpenRows : List (Row 11) := [rowB, rowD]

/-- The partial assignment of the non-normal refinement of Nyikos's question: first countable,
separable, countably compact, regular, not normal and not compact. -/
def nonNormalNyikosCells : List (Fin 11 × Bool) :=
  [(3, true), (5, true), (8, true), (1, true), (2, false), (7, false)]

/-- The non-normal open rows are exactly the consistent rows that are first countable,
separable, countably compact and regular, but neither normal nor compact. -/
theorem consistentExtensions_nonNormalOpenRows :
    data.ConsistentExtensions nonNormalNyikosCells nonNormalOpenRows := by
  decide +kernel

/-- The non-normal open rows are exactly the consistent rows that are first countable,
separable, countably compact and regular, but neither normal nor compact. -/
theorem mem_nonNormalOpenRows_iff {r : Row 11} :
    r ∈ nonNormalOpenRows ↔ data.Consistent r ∧ r 3 = true ∧ r 5 = true ∧ r 8 = true ∧
      r 1 = true ∧ r 2 = false ∧ r 7 = false := by
  rw [consistentExtensions_nonNormalOpenRows r]
  simp [Row.Extends, nonNormalNyikosCells]

/-- Some space realises one of the two non-normal open rows if and only if some space is first
countable, separable, countably compact and regular, but neither normal nor compact. -/
theorem exists_realises_nonNormalOpenRows_iff :
    (∃ r ∈ nonNormalOpenRows, ∃ X : TopCat.{u}, Realises X r) ↔
      ∃ X : TopCat.{u}, FirstCountableTopology X ∧ SeparableSpace X ∧
        CountablyCompactSpace X ∧ RegularSpace X ∧ ¬NormalSpace X ∧ ¬CompactSpace X := by
  rw [data.exists_mem_realises_iff valid consistentExtensions_nonNormalOpenRows]
  simp [nonNormalNyikosCells, prop, firstCountable, separable, countablyCompact, regular, normal,
    compact]

/-- An open row that is not one of the two non-normal ones is one of the two normal ones. -/
theorem mem_normalOpenRows_of_mem_openRows {r : Row 11} (h : r ∈ openRows)
    (hn : r ∉ nonNormalOpenRows) : r ∈ normalOpenRows := by
  simp only [openRows, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl <;> revert hn <;> decide

/-- Exactly 120 of the 2048 rows are consistent and not one of the non-normal open rows. -/
theorem card_consistent_not_mem_nonNormalOpenRows :
    ((Row.all 11).filter fun r ↦
      decide (data.Consistent r) && !Row.memB nonNormalOpenRows r).length = 120 := by
  decide +kernel

/-- Exactly 118 of the 2048 rows are consistent, not one of the non-normal open rows and not one
of the rows that need Vaughan's space. -/
theorem card_consistent_not_mem_nonNormalOpenRows_append_vaughanRows :
    ((Row.all 11).filter fun r ↦
      decide (data.Consistent r) && !Row.memB (nonNormalOpenRows ++ vaughanRows) r).length =
        118 := by
  decide +kernel

/-! ### Under `𝔱 = ℵ₁` -/

section TowerNumber

variable (h : 𝔱 = Cardinal.aleph 1)
include h

/-- If `𝔱 = ℵ₁`, the Franklin–Rajagopalan space realises the open row `S5.rowA`: it is normal,
first countable, separable, sequentially compact and Hausdorff, but not compact. -/
theorem realises_franklinRajagopalan_rowA_of_towerNumber :
    Realises FranklinRajagopalan rowA :=
  have := FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq h
  realises_rowA FranklinRajagopalan.not_compactSpace

/-- If `𝔱 = ℵ₁`, the disjoint sum of the Franklin–Rajagopalan space and the two-point indiscrete
space realises the open row `S5.rowC`. -/
theorem realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber :
    Realises (FranklinRajagopalan ⊕ WithTopology Bool ⊤) rowC :=
  realises_sum_withTopology_bool_top_rowC (realises_franklinRajagopalan_rowA_of_towerNumber h)

/-- If `𝔱 = ℵ₁`, both normal open rows are realised by a space in `Type`. -/
theorem exists_realises_normalOpenRows_of_towerNumber :
    ∀ r ∈ normalOpenRows, ∃ X : TopCat.{0}, Realises X r := by
  simp only [normalOpenRows, List.mem_cons, List.not_mem_nil, or_false]
  rintro r (rfl | rfl)
  · exact ⟨TopCat.of FranklinRajagopalan, realises_franklinRajagopalan_rowA_of_towerNumber h⟩
  · exact ⟨TopCat.of (FranklinRajagopalan ⊕ WithTopology Bool ⊤),
      realises_sum_franklinRajagopalan_withTopology_bool_top_rowC_of_towerNumber h⟩

/-- **Completeness of the highlights study under `𝔱 = ℵ₁`**, in every universe: a row other than
the two non-normal open rows and the two rows that need Vaughan's space is realised by some
topological space if and only if it satisfies the twenty clauses. -/
theorem exists_topCat_realises_iff_consistent_of_towerNumber {r : Row 11}
    (hr : r ∉ nonNormalOpenRows ++ vaughanRows) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r := by
  rw [List.mem_append, not_or] at hr
  by_cases ho : r ∈ openRows
  · exact ⟨fun ⟨_, hX⟩ ↦ valid.consistent hX, fun _ ↦ exists_realises_of_exists_realises
      (exists_realises_normalOpenRows_of_towerNumber h r
        (mem_normalOpenRows_of_mem_openRows ho hr.1))⟩
  · exact exists_topCat_realises_iff_consistent_of_not_mem_pendingRows
      (by rw [pendingRows, List.mem_append, not_or]; exact ⟨ho, hr.2⟩)

/-- **Completeness of the highlights study under `𝔱 = ℵ₁`, given Vaughan's space**, in every
universe: if some space realises Vaughan's row, a row other than the two non-normal open rows is
realised by some topological space if and only if it satisfies the twenty clauses. -/
theorem exists_topCat_realises_iff_consistent_of_towerNumber_of_vaughan (V : TopCat.{0})
    (hV : Realises V vaughanRow) {r : Row 11} (hr : r ∉ nonNormalOpenRows) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r := by
  by_cases ho : r ∈ openRows
  · exact ⟨fun ⟨_, hX⟩ ↦ valid.consistent hX, fun _ ↦ exists_realises_of_exists_realises
      (exists_realises_normalOpenRows_of_towerNumber h r
        (mem_normalOpenRows_of_mem_openRows ho hr))⟩
  · exact exists_topCat_realises_iff_consistent_of_vaughan V hV ho

/-- If `𝔱 = ℵ₁`, between 118 and 122 of the 2048 combinations of the eleven properties of the
highlights study are realised by a topological space (in any universe). -/
theorem ncard_setOf_realisable_mem_of_towerNumber :
    {r : Row 11 | ∃ X : TopCat.{u}, Realises X r}.ncard ∈ Set.Icc 118 122 := by
  have := data.ncard_mem_Icc (O := nonNormalOpenRows ++ vaughanRows)
    (S := {r | ∃ X : TopCat.{u}, Realises X r})
    (fun r hr hO ↦ (exists_topCat_realises_iff_consistent_of_towerNumber h hO).2 hr)
    fun _ ⟨_, hX⟩ ↦ valid.consistent hX
  rwa [card_consistent, card_consistent_not_mem_nonNormalOpenRows_append_vaughanRows] at this

/-- If `𝔱 = ℵ₁` and some space realises Vaughan's row, between 120 and 122 of the 2048
combinations of the eleven properties of the highlights study are realised by a topological space
(in any universe). -/
theorem ncard_setOf_realisable_mem_of_towerNumber_of_vaughan (V : TopCat.{0})
    (hV : Realises V vaughanRow) :
    {r : Row 11 | ∃ X : TopCat.{u}, Realises X r}.ncard ∈ Set.Icc 120 122 := by
  have := data.ncard_mem_Icc (O := nonNormalOpenRows) (S := {r | ∃ X : TopCat.{u}, Realises X r})
    (fun r hr hO ↦ (exists_topCat_realises_iff_consistent_of_towerNumber_of_vaughan h V hV hO).2
      hr)
    fun _ ⟨_, hX⟩ ↦ valid.consistent hX
  rwa [card_consistent, card_consistent_not_mem_nonNormalOpenRows] at this

end TowerNumber

/-! ### Under the continuum hypothesis -/

section ContinuumHypothesis

variable (h : Cardinal.continuum.{0} = Cardinal.aleph 1)
include h

/-- **Completeness of the highlights study under the continuum hypothesis**, in every universe:
a row other than the two non-normal open rows and the two rows that need Vaughan's space is
realised by some topological space if and only if it satisfies the twenty clauses. -/
theorem exists_topCat_realises_iff_consistent_of_ch {r : Row 11}
    (hr : r ∉ nonNormalOpenRows ++ vaughanRows) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r :=
  exists_topCat_realises_iff_consistent_of_towerNumber
    (towerNumber_eq_aleph_one_of_continuum_eq h) hr

/-- **Completeness of the highlights study under the continuum hypothesis, given Vaughan's
space**, in every universe: a row other than the two non-normal open rows is realised by some
topological space if and only if it satisfies the twenty clauses. -/
theorem exists_topCat_realises_iff_consistent_of_ch_of_vaughan (V : TopCat.{0})
    (hV : Realises V vaughanRow) {r : Row 11} (hr : r ∉ nonNormalOpenRows) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r :=
  exists_topCat_realises_iff_consistent_of_towerNumber_of_vaughan
    (towerNumber_eq_aleph_one_of_continuum_eq h) V hV hr

end ContinuumHypothesis

end TopologyByExample.Slices.S5
