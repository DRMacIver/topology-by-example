/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerSides
public import TopologyByExample.Spaces.SplitPowerLarge
public import TopologyByExample.Spaces.SplitPowerWeight

/-!
# Index sets of split Cantor powers

Finite member sizes, countable and uncountable sets of indices,
and the comparisons with continuum many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal CardinalCharacteristics Cardinals

variable {I : Type}

theorem three_of_infinite (I : Type) [Infinite I] : Three I := by
  let e := Infinite.natEmbedding I
  exact ⟨e 0, e 1, e 2, e.injective.ne (by decide), e.injective.ne (by decide),
    e.injective.ne (by decide)⟩

theorem index_countable {n : ℕ} (h : Nonempty (Fin n ≃ I)) : Countable I :=
  h.some.symm.injective.countable

theorem index_two (h : Nonempty (Fin 2 ≃ I)) : Two I :=
  ⟨h.some 0, h.some 1, h.some.injective.ne (by decide)⟩

theorem index_three (h : Nonempty (Fin 3 ≃ I)) : Three I :=
  ⟨h.some 0, h.some 1, h.some 2, h.some.injective.ne (by decide),
    h.some.injective.ne (by decide), h.some.injective.ne (by decide)⟩

theorem small_countable (I : Type) [Countable I] : #I ≤ 𝔠 :=
  mk_le_aleph0.trans aleph0_le_continuum

theorem small_one (h : #I = ℵ₁) : #I ≤ 𝔠 :=
  h.le.trans (aleph_one_le_iff.mpr aleph0_lt_continuum)

theorem uncountable_one (h : #I = ℵ₁) : Uncountable I :=
  aleph0_lt_mk_iff.mp (aleph0_lt_aleph_one.trans_eq h.symm)

theorem uncountable_large (h : 𝔠 ≤ #I) : Uncountable I :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le h)

/-- Index set of the first uncountable cardinality. -/
abbrev FirstIndex := (ℵ₁ : Cardinal.{0}).out

theorem mk_first : #FirstIndex = ℵ₁ := mk_out _

instance : Uncountable FirstIndex := uncountable_one mk_first

theorem large_index : 2 ^ 𝔠 ≤ #(Set ℝ) := by rw [mk_set, mk_real]

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem small_weight [Nonempty I] (h : #I ≤ 𝔠) : WeightAtMostContinuum (I → A.Point) :=
  weight_le_continuum_iff.mp
    ((A.weight_eq I).trans_le (max_le h ((mk_set_le _).trans_eq cantor_card)))

theorem not_small_weight (h : 𝔠 < #I) : ¬WeightAtMostContinuum (I → A.Point) :=
  fun hw ↦ h.not_ge ((A.factors_weight I).trans (weight_le_continuum_iff.mpr hw))

theorem large_size (h : 2 ^ 𝔠 ≤ #I) : ¬#(I → A.Point) ≤ 2 ^ 𝔠 := by
  rw [A.large_card I ((aleph0_le_continuum.trans (Cardinal.cantor _).le).trans h)]
  exact (h.trans_lt (Cardinal.cantor _)).not_ge

theorem index_seq (h : #I = ℵ₁) (hs : splittingNumber ≠ ℵ₁) :
    SeqCompactSpace (I → A.Point) :=
  A.seq_compact I (h.trans_lt (lt_of_le_of_ne aleph_one_le_splittingNumber hs.symm))

theorem index_no_seq (h : #I = ℵ₁) (hs : splittingNumber = ℵ₁) :
    ¬SeqCompactSpace (I → A.Point) :=
  fun he ↦ ((A.seq_iff I).mp he).ne (h.trans hs.symm)

end SplitSet

end TopologyByExample.SplitPower
