/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.AlphaCsNetwork

/-!
# Weak first countability under quotient maps

Finite fibres permit a common bound on the weak base indices. With
countable fibres a bound on the number of simultaneous limits
gives countable cs*-character. The α₄ condition then gives the
weak base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.RadialMore.Weak

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {q : X → Y}

/-- The images of a weak base test openness in a quotient. The tests
over a single point may still be indexed by a large fibre. -/
theorem image_test (h : IsQuotientMap q) [Weak X] :
    ∃ D : X → ℕ → Set Y, (∀ i n, q i ∈ D i n) ∧ (∀ i, Antitone (D i)) ∧
      ∀ U, IsOpen U ↔ ∀ i, q i ∈ U → ∃ n, D i n ⊆ U := by
  obtain ⟨B, hr, ha, ho⟩ := Weak.out (X := X)
  refine ⟨fun i n ↦ q '' B i n, fun i n ↦ mem_image_of_mem _ (hr i n),
    fun i _ _ e ↦ image_mono (ha i e), fun U ↦ ?_⟩
  rw [← h.isOpen_preimage, ho]
  simp only [image_subset_iff, mem_preimage]

/-- Every finite-to-one quotient of a weakly first countable space
is weakly first countable. -/
theorem quotient_finite (h : IsQuotientMap q) [Weak X]
    (hf : ∀ y, (q ⁻¹' {y}).Finite) : Weak Y := by
  obtain ⟨D, hr, ha, ho⟩ := image_test h
  refine ⟨fun y n ↦ ⋃ i, ⋃ (_ : q i = y), D i n, fun y n ↦ ?_,
    fun y _ _ e ↦ iUnion₂_mono fun i _ ↦ ha i e, fun U ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := h.surjective y
    exact mem_iUnion₂.mpr ⟨i, rfl, hr i n⟩
  rw [ho]
  constructor
  · intro hu y hy
    let F := q ⁻¹' ({y} : Set Y)
    have : Finite F := (hf y).to_subtype
    choose k hk using fun i : F ↦ hu i.val ((show q i.val = y from i.property).symm ▸ hy)
    obtain ⟨n, hn⟩ := (finite_range k).bddAbove
    exact ⟨n, iUnion₂_subset fun i hi ↦
      (ha i (hn (mem_range_self ⟨i, hi⟩))).trans (hk ⟨i, hi⟩)⟩
  intro hu i hi
  obtain ⟨n, hn⟩ := hu (q i) hi
  exact ⟨n, fun _ hz ↦ hn (mem_iUnion₂.mpr ⟨i, rfl, hz⟩)⟩

section Local

variable [T1Space Y] {D : X → ℕ → Set Y}
  (ha : ∀ i, Antitone (D i))
  (ho : ∀ U, IsOpen U ↔ ∀ i, q i ∈ U → ∃ n, D i n ⊆ U)

omit [TopologicalSpace X] in
include ha ho in
/-- Without the centre, a set meeting every level meets it infinitely often. -/
theorem infinite_hits {i : X} {S : Set Y} (hi : q i ∉ S)
    (hs : ∀ k, (D i k ∩ S).Nonempty) (k : ℕ) : (D i k ∩ S).Infinite := by
  intro hfin
  obtain ⟨m, hm⟩ := (ho _).mp hfin.isClosed.isOpen_compl i
    (show q i ∈ (D i k ∩ S)ᶜ from fun h ↦ hi h.2)
  obtain ⟨z, hz, hz'⟩ := hs (max m k)
  exact hm (ha i (le_max_left ..) hz) ⟨ha i (le_max_right ..) hz, hz'⟩

/-- In a countable-to-one quotient, weak tests above the limit form
a cs*-network if there is a finite bound on simultaneous limits. -/
theorem csStar_bounded (h : IsQuotientMap q) [Weak X]
    (hc : ∀ y, (q ⁻¹' {y}).Countable) (hb : WeakLimits.Bounded Y) :
    Alpha.CountableCsStar Y := by
  obtain ⟨B, -, ha, ho⟩ := image_test h
  intro y
  refine ⟨⋃ i ∈ q ⁻¹' {y}, range (B i), (hc y).biUnion fun i _ ↦ countable_range _,
    fun U hu hy S hS hs ↦ ?_⟩
  let T := S \ {y}
  have ht : Alpha.Converges y T :=
    fun U hu ↦ (hs U hu).subset (sdiff_subset_sdiff_left sdiff_subset)
  obtain ⟨i, hi, he⟩ := hb.hits ha ho ht (hS.sdiff (finite_singleton y)) (fun h ↦ h.2 rfl)
  obtain ⟨k, hk⟩ := (ho U).mp hu i (hi.symm ▸ hy)
  exact ⟨B i k, mem_iUnion₂.mpr ⟨i, hi, mem_range_self k⟩, hk,
    (infinite_hits (S := T) (i := i) ha ho (fun h ↦ h.2 hi) he k).mono
      (inter_subset_inter Subset.rfl sdiff_subset)⟩

/-- Countable-to-one quotients retain weak first countability when the
target is T₁, is α₄ and has a finite bound on simultaneous limits. -/
theorem quotient_countable (h : IsQuotientMap q) [Weak X] [Alpha.Space .four Y]
    (hc : ∀ y, (q ⁻¹' {y}).Countable) (hb : WeakLimits.Bounded Y) : Weak Y := by
  have : SequentialSpace X := RadialMore.sequential
  have : SequentialSpace Y := h.sequentialSpace
  exact (csStar_bounded h hc hb).weak

end Local

end TopologyByExample.RadialMore.Weak
