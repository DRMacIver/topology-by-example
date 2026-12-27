/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailIntervals

/-!
# Tagged rows and their bounded initial segments

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

/-- Each countable assignment admits countably many representatives
whose initial segments supply all patterns on the required coordinates. -/
def Captures {I D : Type} [LinearOrder I] (s : D → Set I) : Prop :=
  ∀ F : D → Set I, (∀ d, (F d).Countable) →
    ∃ R : Set D, R.Countable ∧ ∃ C : Set I, C.Countable ∧
      (∀ r ∈ R, F r ⊆ C) ∧ ∀ d, ∃ r ∈ R, ∃ a : I,
        ∀ i ∈ C, i ∈ s d ↔ i ∈ s r ∧ i < a

/-- Almost disjoint cofinal rows with countable representatives. -/
structure Data (I D : Type) [LinearOrder I] where
  /-- The row indexed by each label. -/
  row : D → Set I
  /-- Each row reaches arbitrarily high coordinates. -/
  cofinal : ∀ d i, ∃ j, i < j ∧ j ∈ row d
  /-- Different rows have bounded intersection. -/
  separate : ∀ d e, d ≠ e → ∃ a, ∀ i, a ≤ i → i ∈ row d → i ∉ row e
  /-- All test assignments have countable representatives. -/
  captures : Captures row

namespace Data

variable {I D : Type} [LinearOrder I] (A : Data I D)

/-- A full row has one private coordinate. -/
def full (d : D) : Set (I ⊕ D) := Sum.inl '' A.row d ∪ {Sum.inr d}

/-- Keep only the ordinary coordinates below the cut. -/
def mask (D : Type) (a : I) : Set (I ⊕ D) := Sum.inl '' Iio a

/-- A bounded initial segment loses its private coordinate. -/
def part (d : D) (a : I) := A.full d ∩ mask D a

/-- All the bounded generating rows up to the cut. -/
def starts (b : I) := {s | ∃ d a, a ≤ b ∧ A.part d a = s}

/-- The generator family includes any bounded prefix as well as the full row. -/
def generators := range A.full ∪ {s | ∃ d a, A.part d a = s}

/-- Boolean group with the topology of agreement on countable sets. -/
abbrev Space := Row (span A.generators)

theorem inl {i : I} {d : D} : Sum.inl i ∈ A.full d ↔ i ∈ A.row d := by
  simp [full]

theorem inr {d e : D} : Sum.inr e ∈ A.full d ↔ e = d := by
  simp [full]

theorem mask_inl {i a : I} : Sum.inl i ∈ mask D a ↔ i < a := by
  simp [mask]

theorem mask_inr {a : I} {d : D} : Sum.inr d ∉ mask D a := by
  simp [mask]

theorem part_inl {i a : I} {d : D} :
    Sum.inl i ∈ A.part d a ↔ i ∈ A.row d ∧ i < a := by
  rw [part, mem_inter_iff, inl, mask_inl]

theorem part_inr {a : I} {d e : D} : Sum.inr e ∉ A.part d a :=
  fun h ↦ mask_inr h.2

theorem starts_subset (b : I) : A.starts b ⊆ A.generators := by
  rintro _ ⟨d, a, _, rfl⟩
  exact Or.inr ⟨d, a, rfl⟩

end Data

end TopologyByExample.TaggedRows
