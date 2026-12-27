/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPartitionImages
public import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Logic.Small.Set
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# The least size of a compact partition of Baire space

The compact partition number is bounded below by the dominating number
and above by the continuum. It bounds the size of any uncountable compact
partition of any Polish space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Filter Topology

namespace TopologyByExample

universe u

namespace CardinalCharacteristics

/-- The least size of a partition of Baire space into compact sets. Empty
fibres are allowed, since discarding them can only reduce the size. -/
@[expose] noncomputable def compactPartitionNumber : Cardinal.{0} :=
  sInf {κ | ∃ (X : Type) (p : (ℕ → ℕ) → X), (∀ x, IsCompact (p ⁻¹' {x})) ∧ #X = κ}

/-- A compact partition achieving the minimum. -/
theorem exists_compact_partition :
    ∃ (X : Type) (p : (ℕ → ℕ) → X), (∀ x, IsCompact (p ⁻¹' {x})) ∧
      #X = compactPartitionNumber := by
  change compactPartitionNumber ∈ {κ | ∃ (X : Type) (p : (ℕ → ℕ) → X),
    (∀ x, IsCompact (p ⁻¹' {x})) ∧ #X = κ}
  exact csInf_mem ⟨_, _, id, fun _ ↦ isCompact_singleton, rfl⟩

/-- The partition into points gives the continuum as an upper bound. -/
theorem compactPartitionNumber_le_continuum : compactPartitionNumber ≤ 𝔠 :=
  csInf_le' ⟨_, id, fun _ ↦ isCompact_singleton, by simp [aleph0_power_aleph0]⟩

variable {X : Type u}

/-- The compact partition number is a lower bound even for index sets in
a larger universe. -/
theorem compactPartitionNumber_le {p : (ℕ → ℕ) → X} (hp : ∀ x, IsCompact (p ⁻¹' {x})) :
    lift.{u} compactPartitionNumber ≤ #X := by
  let e := equivShrink.{0} (range p)
  let q := e ∘ rangeFactorization p
  have hq (y : Shrink.{0} (range p)) : IsCompact (q ⁻¹' {y}) := by
    convert hp (e.symm y).val using 1
    ext t
    exact e.eq_symm_apply.symm.trans Subtype.ext_iff
  have h : compactPartitionNumber ≤ #(Shrink.{0} (range p)) :=
    csInf_le' ⟨_, q, hq, rfl⟩
  exact le_trans (lift_le.{u}.mpr h) (by simpa using mk_set_le (range p))

/-- A set has enough labels for a compact partition of Baire space exactly
when its cardinality is at least the compact partition number. -/
theorem compactPartitionNumber_le_iff :
    lift.{u} compactPartitionNumber ≤ #X ↔
      ∃ p : (ℕ → ℕ) → X, ∀ x, IsCompact (p ⁻¹' {x}) := by
  refine ⟨fun h ↦ ?_, fun ⟨_, hp⟩ ↦ compactPartitionNumber_le hp⟩
  obtain ⟨Y, p, hp, hy⟩ := exists_compact_partition
  obtain ⟨e⟩ : Nonempty (Y ↪ X) := lift_mk_le'.mp (by simpa [hy] using h)
  refine ⟨e ∘ p, fun x ↦ ?_⟩
  by_cases hx : x ∈ range e
  · obtain ⟨y, rfl⟩ := hx
    simpa [preimage, e.injective.eq_iff] using hp y
  have he : (e ∘ p) ⁻¹' {x} = ∅ := eq_empty_of_forall_notMem fun _ h ↦ hx ⟨_, h⟩
  rw [he]
  exact isCompact_empty

end CardinalCharacteristics

open CardinalCharacteristics

variable {X : Type u}

namespace CompactPartitions

/-- Every compact set of functions is bounded coordinate by coordinate.
Consequently, the size of a compact cover of Baire space is at least the
dominating number. -/
theorem dominatingNumber_le_of_cover {F : X → Set (ℕ → ℕ)} (hf : ∀ x, IsCompact (F x))
    (hu : ∀ f, ∃ x, f ∈ F x) : lift.{u} dominatingNumber ≤ #X := by
  have hb (x : X) (n : ℕ) : ∃ k : ℕ, ∀ f ∈ F x, f n ≤ k := by
    obtain ⟨k, hk⟩ := ((hf x).image (continuous_apply n)).finite_of_discrete.bddAbove
    exact ⟨k, fun _ h ↦ hk (mem_image_of_mem (fun f ↦ f n) h)⟩
  choose g hg using hb
  have hd : IsDominating (range g) := by
    intro f
    obtain ⟨x, hx⟩ := hu f
    exact ⟨_, mem_range_self x, Eventually.of_forall fun n ↦ hg x n f hx⟩
  exact (lift_le.mpr hd.dominatingNumber_le).trans (by
    simpa using mk_range_le_lift (f := g))

/-- Compact partitions in arbitrary Polish spaces have at least the compact
partition number of parts whenever they have uncountably many parts. -/
theorem lower_bound {K : Type*} [TopologicalSpace K] [PolishSpace K] {p : K → X}
    (hp : ∀ x, IsCompact (p ⁻¹' {x})) (hu : ¬(range p).Countable) :
    lift.{u} compactPartitionNumber ≤ #(range p) := by
  obtain ⟨e, -, -, he⟩ := exists_embedding_of_uncountable hp hu countable_empty
  apply compactPartitionNumber_le (p := fun t ↦ ⟨p (e t), mem_range_self _⟩)
  intro x
  convert he x.val using 1
  ext t
  exact Subtype.ext_iff

end CompactPartitions

/-- The dominating number is at most the compact partition number. -/
theorem CardinalCharacteristics.dominatingNumber_le_compactPartitionNumber :
    dominatingNumber ≤ compactPartitionNumber := by
  obtain ⟨X, p, hp, hx⟩ := exists_compact_partition
  rw [← hx]
  simpa using CompactPartitions.dominatingNumber_le_of_cover
    (F := fun x ↦ p ⁻¹' {x}) hp (fun f ↦ ⟨p f, rfl⟩)

/-- The compact partition number lies between the dominating number and the continuum. -/
theorem CardinalCharacteristics.compactPartitionNumber_bounds :
    dominatingNumber ≤ compactPartitionNumber ∧ compactPartitionNumber ≤ 𝔠 :=
  ⟨dominatingNumber_le_compactPartitionNumber, compactPartitionNumber_le_continuum⟩

/-- A set large enough to label a compact partition is uncountable. -/
theorem CardinalCharacteristics.aleph0_lt_of_compactPartitionNumber_le
    {κ : Cardinal.{u}} (h : lift.{u} compactPartitionNumber ≤ κ) : ℵ₀ < κ := by
  have hlt := aleph0_lt_boundingNumber.trans_le
    (boundingNumber_le_dominatingNumber.trans dominatingNumber_le_compactPartitionNumber)
  exact (by simpa using lift_lt.{0, u}.mpr hlt : ℵ₀ < lift.{u} compactPartitionNumber).trans_le h

end TopologyByExample
