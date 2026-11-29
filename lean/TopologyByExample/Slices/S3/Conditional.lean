/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.S3.Complete

/-!
# The third study under `𝔱 = ℵ₁` and under the continuum hypothesis

The two open rows of the merged study, `S3.rowA` and `S3.rowB`, are the first countable,
separable, countably compact Hausdorff spaces that are not compact (Nyikos's question). Whether
such a space exists is not settled here in ZFC. If the tower number `𝔱` is `ℵ₁`, the
Franklin–Rajagopalan space is first countable, so it realises `S3.rowB`, and its countable power
realises `S3.rowA`. Then the decision procedure is complete on every row, and exactly 88 of the
2048 combinations occur. The continuum hypothesis implies `𝔱 = ℵ₁`, so the same holds under it.

Every hypothesis is an explicit argument (`towerNumber = Cardinal.aleph 1`, or
`Cardinal.continuum.{0} = Cardinal.aleph 1` for the continuum hypothesis), so the results depend
only on the standard axioms.

## Main statements

* `S3.realises_franklinRajagopalan_rowB_of_towerNumber`,
  `S3.realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber`: under `𝔱 = ℵ₁`, the
  Franklin–Rajagopalan space and its countable power realise the two open rows;
* `S3.exists_realises_open_of_towerNumber`: under `𝔱 = ℵ₁`, both open rows are realised;
* `S3.exists_topCat_realises_iff_consistent_of_towerNumber`: under `𝔱 = ℵ₁`, a row is realised
  by some topological space (in any universe) if and only if it satisfies the seventeen clauses;
* `S3.ncard_setOf_realisable_of_towerNumber`: under `𝔱 = ℵ₁`, exactly 88 rows are realised;
* `S3.exists_realises_open_of_ch`, `S3.exists_topCat_realises_iff_consistent_of_ch`,
  `S3.ncard_setOf_realisable_of_ch`: the same under the continuum hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.Slices.S3

universe u

/-! ### Under `𝔱 = ℵ₁` -/

section TowerNumber

variable (h : 𝔱 = Cardinal.aleph 1)
include h

/-- If `𝔱 = ℵ₁`, the Franklin–Rajagopalan space realises the open row `S3.rowB`: it is first
countable, separable, sequentially and weakly locally compact and Hausdorff, but not compact. -/
theorem realises_franklinRajagopalan_rowB_of_towerNumber :
    Realises FranklinRajagopalan rowB :=
  have := FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq h
  realises_rowB FranklinRajagopalan.not_compactSpace

/-- If `𝔱 = ℵ₁`, the countable power of the Franklin–Rajagopalan space realises the open row
`S3.rowA`. -/
theorem realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber :
    Realises (ℕ → FranklinRajagopalan) rowA :=
  realises_pi_nat_rowA (realises_franklinRajagopalan_rowB_of_towerNumber h)

/-- If `𝔱 = ℵ₁`, both open rows of the merged study are realised by a space in `Type`. -/
theorem exists_realises_open_of_towerNumber :
    ∀ r ∈ openRows, ∃ X : TopCat.{0}, Realises X r := by
  simp only [openRows, List.mem_cons, List.not_mem_nil, or_false]
  rintro r (rfl | rfl)
  · exact ⟨TopCat.of (ℕ → FranklinRajagopalan),
      realises_pi_nat_franklinRajagopalan_rowA_of_towerNumber h⟩
  · exact ⟨TopCat.of FranklinRajagopalan, realises_franklinRajagopalan_rowB_of_towerNumber h⟩

/-- **Completeness of the merged study under `𝔱 = ℵ₁`**, in every universe: a row is realised by
some topological space if and only if it satisfies the seventeen clauses. -/
theorem exists_topCat_realises_iff_consistent_of_towerNumber (r : Row 11) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r :=
  exists_realises_iff_consistent_of_open baseSpaces (exists_realises_open_of_towerNumber h) r

/-- If `𝔱 = ℵ₁`, exactly 88 of the 2048 combinations of the eleven properties of the merged study
are realised by a topological space (in any universe). -/
theorem ncard_setOf_realisable_of_towerNumber :
    {r : Row 11 | ∃ X : TopCat.{u}, Realises X r}.ncard = 88 := by
  have : {r : Row 11 | ∃ X : TopCat.{u}, Realises X r} =
      ↑(Finset.univ.filter fun r : Row 11 ↦ data.Consistent r) := by
    ext r
    simp [exists_topCat_realises_iff_consistent_of_towerNumber h]
  rw [this, Set.ncard_coe_finset, Row.card_filter_eq_length, card_consistent]

end TowerNumber

/-! ### Under the continuum hypothesis -/

section ContinuumHypothesis

variable (h : Cardinal.continuum.{0} = Cardinal.aleph 1)
include h

/-- Under the continuum hypothesis, both open rows of the merged study are realised by a space in
`Type`. -/
theorem exists_realises_open_of_ch : ∀ r ∈ openRows, ∃ X : TopCat.{0}, Realises X r :=
  exists_realises_open_of_towerNumber (towerNumber_eq_aleph_one_of_continuum_eq h)

/-- **Completeness of the merged study under the continuum hypothesis**, in every universe: a row
is realised by some topological space if and only if it satisfies the seventeen clauses. -/
theorem exists_topCat_realises_iff_consistent_of_ch (r : Row 11) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r :=
  exists_topCat_realises_iff_consistent_of_towerNumber
    (towerNumber_eq_aleph_one_of_continuum_eq h) r

/-- Under the continuum hypothesis, exactly 88 of the 2048 combinations of the eleven properties
of the merged study are realised by a topological space (in any universe). -/
theorem ncard_setOf_realisable_of_ch :
    {r : Row 11 | ∃ X : TopCat.{u}, Realises X r}.ncard = 88 :=
  ncard_setOf_realisable_of_towerNumber (towerNumber_eq_aleph_one_of_continuum_eq h)

end ContinuumHypothesis

end TopologyByExample.Slices.S3
