/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalCardinality
public import TopologyByExample.Spaces.DirectionalIntervalSplitting

/-!
# Examples on specific index sets

Specialise the size and sequential compactness formulae at the first
uncountable cardinal, the continuum and its power set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Cardinal CardinalCharacteristics

variable {ι : Type}

/-- Countable index sets have size at most continuum. -/
theorem small_of_countable (ι : Type) [Countable ι] : #ι ≤ 𝔠 :=
  mk_le_aleph0.trans aleph0_lt_continuum.le

/-- Index sets of size at least continuum are uncountable. -/
theorem uncountable_of_le (h : 𝔠 ≤ #ι) : Uncountable ι :=
  not_countable_iff.mp fun hc ↦ aleph0_lt_continuum.not_ge (h.trans (mk_le_aleph0_iff.mpr hc))

/-- The size at the continuum. -/
theorem cardinality_continuum (h : #ι = 𝔠) : #(ι → Space) = 2 ^ 𝔠 := by
  have := uncountable_of_le h.ge
  rw [cardinality_infinite, h]

/-- The power on a power set of the reals exceeds two to the continuum. -/
theorem not_cardinality_bound (h : 2 ^ 𝔠 ≤ #ι) : ¬#(ι → Space) ≤ 2 ^ 𝔠 := by
  have := uncountable_of_le ((cantor 𝔠).le.trans h)
  rw [cardinality_infinite]
  exact (h.trans_lt (cantor #ι)).not_ge

/-- The power set of the reals meets the large cardinality condition. -/
theorem large_index : 2 ^ 𝔠 ≤ #(Set ℝ) := by simp only [mk_set, mk_real, le_refl]

/-- An index set of the first uncountable size. -/
abbrev FirstUncountable := (aleph 1 : Cardinal.{0}).out

theorem mk_firstUncountable : #FirstUncountable = aleph 1 := mk_out _

theorem uncountable_of_aleph_one (h : #ι = aleph 1) : Uncountable ι :=
  not_countable_iff.mp fun hc ↦
    aleph0_lt_aleph_one.not_ge (h.ge.trans (mk_le_aleph0_iff.mpr hc))

instance : Uncountable FirstUncountable := uncountable_of_aleph_one mk_firstUncountable

theorem small_of_aleph_one (h : #ι = aleph 1) : #ι ≤ 𝔠 :=
  h.le.trans (aleph_one_le_splittingNumber.trans splittingNumber_le_continuum)

/-- Countable powers are sequentially compact. -/
theorem seqCompact_countable (ι : Type) [Countable ι] : SeqCompactSpace (ι → Space) :=
  seqCompact ι (mk_le_aleph0.trans_lt aleph0_lt_splittingNumber)

/-- Continuum many coordinates always preclude sequential compactness. -/
theorem not_seqCompact (h : 𝔠 ≤ #ι) : ¬SeqCompactSpace (ι → Space) :=
  fun hs ↦ (lt_splittingNumber ι hs).not_ge (splittingNumber_le_continuum.trans h)

/-- The first uncountable power is sequentially compact if the splitting number is larger. -/
theorem seqCompact_aleph_one (h : splittingNumber ≠ aleph 1) :
    SeqCompactSpace (FirstUncountable → Space) :=
  seqCompact _ (mk_firstUncountable.trans_lt (lt_of_le_of_ne aleph_one_le_splittingNumber h.symm))

/-- At equality, the first uncountable power fails sequential compactness. -/
theorem not_seqCompact_aleph_one (h : splittingNumber = aleph 1) :
    ¬SeqCompactSpace (FirstUncountable → Space) :=
  fun hs ↦ (lt_splittingNumber _ hs).ne (mk_firstUncountable.trans h.symm)

end TopologyByExample.DirectionalInterval
