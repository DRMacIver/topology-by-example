/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BinaryChevronBases
public import TopologyByExample.Spaces.BinaryChevronDensity
public import TopologyByExample.Spaces.BinaryChevronLevels
public import TopologyByExample.Spaces.BinaryChevronSeparation
public import Mathlib.Order.Interval.Set.WithBotTop
import Mathlib.Order.Interval.Finset.Nat

/-!
# Index orders for full binary trees

We use the orders of types ω and ω + 1, and the initial ordinals of the
cardinals 𝔠 and 2^𝔠. These distinguish the ordinary chevron topology and
its finite-coordinate coarsening in several ranges of heights.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.BinaryChevron

/-- In the Cantor tree each whole prefix observation tests only finitely many bits. -/
theorem nat_finite : ∀ i : ℕ, (Iic i).Finite := finite_Iic

/-- In the next taller tree the final bit has infinitely many predecessors. -/
theorem withTop_infinite : ∃ i : WithTop ℕ, (Iio i).Infinite := by
  refine ⟨⊤, ?_⟩
  rw [← WithTop.range_coe]
  exact infinite_range_of_injective WithTop.coe_injective

/-- If a bit follows infinitely many others, the index set is infinite. -/
theorem infinite_of_long {I : Type} [LinearOrder I] (h : ∃ i : I, (Iio i).Infinite) :
    Infinite I := by
  have := h.choose_spec.to_subtype
  exact Infinite.of_injective (Subtype.val : Iio h.choose → I) Subtype.val_injective

/-- Orders of size at least the continuum are uncountable. -/
theorem uncountable_of_large {I : Type} (h : 𝔠 ≤ #I) : Uncountable I :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le h)

/-- A well-order strictly larger than the continuum. -/
abbrev LargeIndex := ((2 : Cardinal.{0}) ^ 𝔠).ord.ToType

/-- Single-bit observations for at least this many positions preclude separability. -/
theorem continuum_lt_largeIndex : 𝔠 < #LargeIndex := by
  rw [mk_ord_toType]
  exact cantor _

end TopologyByExample.BinaryChevron
