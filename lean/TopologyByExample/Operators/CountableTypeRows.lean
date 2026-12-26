/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacterRemainder
public import TopologyByExample.Operators.CofiniteLayer
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.CofiniteRow
import Mathlib.Tactic.TypeStar

/-!
# Countable type on adjoining a compact layer or a convergent row

A compact layer can always be adjoined to a compact witness. A row
converging to every point can be adjoined to any nonempty one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X]

namespace CofiniteRow

private theorem compact_with_dots (L : Set X) (hn : L.Nonempty) (hk : IsCompact L) :
    IsCompact (base '' L ∪ (range base)ᶜ) := by
  obtain ⟨x, hx⟩ := hn
  have he : base '' L ∪ (range base)ᶜ =
      base '' L ∪ insert (base x) (range dot) := by
    ext y
    cases y with
    | base z =>
      simp only [mem_union, mem_image, base.injEq, exists_eq_right, mem_compl_iff, mem_range,
        exists_eq, not_true_eq_false, or_false, union_insert, mem_insert_iff, reduceCtorEq,
        exists_const, iff_or_self]
      exact fun hz ↦ hz.symm ▸ hx
    | dot n => simp
  rw [he]
  exact (hk.image continuous_base).union (tendsto_dot x).isCompact_insert_range

private theorem of_empty (h : IsEmpty X) : CountableTypeSpace (CofiniteRow X) := by
  have : DiscreteTopology (CofiniteRow X) := discreteTopology_iff_isOpen_singleton.mpr fun z ↦ by
    cases z with
    | base x => exact (h.false x).elim
    | dot n => exact (clopen_dot n).2
  exact CountableTypeSpace.of_pseudoMetrizable

/-- The cofinite row extension is of countable type exactly when the base is. -/
theorem countableType_iff : CountableTypeSpace (CofiniteRow X) ↔ CountableTypeSpace X :=
  ⟨fun h ↦ h.preimage closed_base.isProperMap,
    CountableTypeSpace.of_remainder closed_base of_empty compact_with_dots⟩

/-- Pointwise countable type is unchanged by a cofinite row extension. -/
theorem pointwiseCountableType_iff :
    PointwiseCountableType (CofiniteRow X) ↔ PointwiseCountableType X :=
  ⟨fun h ↦ h.preimage closed_base.isProperMap,
    PointwiseCountableType.of_remainder closed_base of_empty compact_with_dots⟩

/-- Each dot forms a nonempty compact open set. -/
theorem compactCountableCharacter : HasCompactSetOfCountableCharacter (CofiniteRow X) :=
  .of_compact_open (singleton_nonempty (dot 0)) isCompact_singleton (clopen_dot _).2

end CofiniteRow

namespace ClosedExtension

private theorem compact_remainder : IsCompact (range (some : X → ClosedExtension X))ᶜ := by
  rw [range_some, compl_compl]
  exact isCompact_singleton

/-- A closed extension preserves and reflects countable type. -/
theorem countableType_iff : CountableTypeSpace (ClosedExtension X) ↔ CountableTypeSpace X :=
  CountableTypeSpace.of_compact_remainder isClosedEmbedding_some compact_remainder

/-- A closed extension preserves and reflects pointwise countable type. -/
theorem pointwiseCountableType_iff :
    PointwiseCountableType (ClosedExtension X) ↔ PointwiseCountableType X :=
  PointwiseCountableType.of_compact_remainder isClosedEmbedding_some compact_remainder

/-- The new singleton is compact and open. -/
theorem compactCountableCharacter : HasCompactSetOfCountableCharacter (ClosedExtension X) :=
  .of_compact_open (singleton_nonempty point) isCompact_singleton isOpen_singleton_point

end ClosedExtension

namespace CofiniteLayer

private theorem compact_remainder : IsCompact (range (old : X → CofiniteLayer X Y))ᶜ := by
  have he : (range (old : X → CofiniteLayer X Y))ᶜ = fresh '' (univ : Set Y) := by
    ext z
    cases z <;> simp
  rw [he]
  exact compact_fresh univ

/-- Adjoining a cofinite layer preserves and reflects countable type. -/
theorem countableType_iff : CountableTypeSpace (CofiniteLayer X Y) ↔ CountableTypeSpace X :=
  CountableTypeSpace.of_compact_remainder closed_old compact_remainder

/-- Adjoining a cofinite layer preserves and reflects pointwise countable type. -/
theorem pointwiseCountableType_iff :
    PointwiseCountableType (CofiniteLayer X Y) ↔ PointwiseCountableType X :=
  PointwiseCountableType.of_compact_remainder closed_old compact_remainder

/-- The cofinite layer itself is compact and open. -/
theorem compactCountableCharacter [Nonempty Y] :
    HasCompactSetOfCountableCharacter (CofiniteLayer X Y) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact .of_compact_open ⟨fresh y, by simp⟩ compact_remainder
    closed_old.isClosed_range.isOpen_compl

end CofiniteLayer

end TopologyByExample
