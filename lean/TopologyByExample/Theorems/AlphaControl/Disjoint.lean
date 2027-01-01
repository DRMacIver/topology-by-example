/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Positive
public import Mathlib.Order.Disjointed
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable disjoint tests and clopen positive codes

A positive Polish family implies that every test is countable within
the support. Conversely, a sequence of disjoint countable tests gives
clopen positive codes indexed by Baire space, cofinal even for
uncountable converging sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.Alpha.Control

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- A sequence of disjoint countable tests inside the support.
Points outside their union are unrestricted. -/
def DisjointTests (x : X) (D : Set X) : Prop :=
  ∃ E : ℕ → Set X, Pairwise (Disjoint on E) ∧
    (∀ n, E n ⊆ D ∧ (E n).Countable) ∧ TestedBy x D E

/-- A family cofinal for all converging sets inside D, with clopen
membership for each point. -/
def ClopenPositive (x : X) (D : Set X) : Prop :=
  ∃ B : Param → Set X, (∀ z ∈ D, IsClopen {p | z ∈ B p}) ∧
    (∀ p, B p ⊆ D ∧ Converges x (B p)) ∧
    ∀ A ⊆ D, Converges x A → ∃ p, A ⊆ B p

private theorem test_countable {P : Type*} [TopologicalSpace P] [SecondCountableTopology P]
    {B : P → Set X} {E : ℕ → Set X} (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p})
    (hf : ∀ p, Converges x (B p)) (hc : Codes x B D univ)
    (he : TestedBy x D E) (n : ℕ) : (D ∩ E n).Countable := by
  obtain ⟨Q, hQ, hd⟩ := exists_countable_dense P
  have ht (p : P) : ((B p ∩ D) ∩ E n).Finite :=
    (he _ inter_subset_right).mp (fun U hu ↦ (hf p U hu).subset
      (sdiff_subset_sdiff inter_subset_left Subset.rfl)) n
  refine (hQ.biUnion (t := fun p _ ↦ (B p ∩ D) ∩ E n)
    fun p _ ↦ (ht p).countable).mono ?_
  rintro z ⟨hz, hze⟩
  obtain ⟨p, -, hp⟩ := hc {z} (singleton_subset_iff.mpr hz) (countable_singleton _)
    fun _ _ ↦ (finite_singleton z).sdiff
  obtain ⟨q, hq, hqz⟩ := hd.exists_mem_open (ho z hz) ⟨p, hp rfl⟩
  exact mem_iUnion₂.mpr ⟨q, hq, ⟨hqz, hz⟩, hze⟩

/-- Any countable family of tests can be made disjoint by retaining
each point only in the first test that contains it. -/
theorem disjoint_of_countablyTested (ht : CountablyTested x D) :
    ∃ E : ℕ → Set X, Pairwise (Disjoint on E) ∧ (∀ n, E n ⊆ D) ∧ TestedBy x D E := by
  classical
  obtain ⟨E, he⟩ := ht
  let F (n : ℕ) := D ∩ disjointed E n
  have sub (n) : F n ⊆ E n := inter_subset_right.trans (disjointed_subset _ _)
  refine ⟨F, fun i j hij ↦ (disjoint_disjointed E hij).mono inter_subset_right
    inter_subset_right, fun _ ↦ inter_subset_left,
      fun A ha ↦ ⟨fun hl n ↦ ((he A ha).mp hl n).subset (inter_subset_inter Subset.rfl
        (sub n)), fun h ↦ (he A ha).mpr fun n ↦ ?_⟩⟩
  refine ((finite_Iic n).biUnion (t := fun i ↦ A ∩ F i) fun i _ ↦ h i).subset ?_
  rintro z ⟨hz, hze⟩
  have hex : ∃ i, z ∈ E i := ⟨n, hze⟩
  refine mem_iUnion₂.mpr ⟨Nat.find hex, Nat.find_min' hex hze, hz, ha hz, ?_⟩
  rw [disjointed_eq_inter_compl]
  exact ⟨Nat.find_spec hex, mem_iInter₂.mpr fun _ hi ↦ Nat.find_min hex hi⟩

/-- If positive codes are available, countable control can be expressed
by disjoint tests each of which is itself countable. -/
theorem disjointTests_of_countable {P : Type*} [TopologicalSpace P] [SecondCountableTopology P]
    {B : P → Set X} (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p})
    (hf : ∀ p, Converges x (B p)) (hc : Codes x B D univ)
    (ht : CountablyTested x D) : DisjointTests x D := by
  obtain ⟨E, hd, hs, he⟩ := disjoint_of_countablyTested ht
  exact ⟨E, hd, fun n ↦ ⟨hs n, (test_countable ho hf hc he n).mono
    (subset_inter (hs n) Subset.rfl)⟩, he⟩

/-- Bound the finitely many indices from each disjoint test by the
matching coordinate of a parameter in Baire space. -/
theorem DisjointTests.clopen (h : DisjointTests x D) : ClopenPositive x D := by
  obtain ⟨E, hd, he, ht⟩ := h
  obtain ⟨g, hg⟩ := countable_iff_exists_injOn.mp (countable_iUnion fun n ↦ (he n).2)
  let B (p : Param) := {z ∈ D | ∀ n, z ∈ E n → g z < p n}
  refine ⟨B, fun z hz ↦ ?_, fun p ↦ ⟨fun _ h ↦ h.1, ?_⟩, fun A ha hl ↦ ?_⟩
  · by_cases h : ∃ n, z ∈ E n
    · obtain ⟨n, hn⟩ := h
      have heq : {p | z ∈ B p} = (fun p : Param ↦ p n) ⁻¹' Ioi (g z) := by
        ext p
        refine ⟨fun h ↦ h.2 n hn, fun h ↦ ⟨hz, fun i hi ↦ ?_⟩⟩
        have he : i = n := by_contra fun e ↦ disjoint_left.mp (hd e) hi hn
        exact he.symm ▸ (show g z < p n from h)
      rw [heq]
      exact (isClopen_discrete _).preimage (continuous_apply n)
    have heq : {p | z ∈ B p} = univ :=
      eq_univ_of_forall fun _ ↦ ⟨hz, fun i hi ↦ (h ⟨i, hi⟩).elim⟩
    exact heq.symm ▸ isClopen_univ
  · apply (ht (B p) (fun _ h ↦ h.1)).mpr
    intro n
    exact (finite_Iio (p n)).of_injOn (f := g) (fun _ hz ↦ hz.1.2 n hz.2)
      (hg.mono (inter_subset_right.trans (subset_iUnion E n)))
  choose m hm using fun n ↦ (((ht _ ha).mp hl n).image g).bddAbove
  exact ⟨fun n ↦ m n + 1, fun z hz ↦ ⟨ha hz, fun n hn ↦
    Nat.lt_succ_of_le (hm n (mem_image_of_mem _ ⟨hz, hn⟩))⟩⟩

end TopologyByExample.Alpha.Control
