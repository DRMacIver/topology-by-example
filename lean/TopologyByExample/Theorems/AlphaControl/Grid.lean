/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Disjoint
import all TopologyByExample.Theorems.AlphaCountableTests

/-!
# A single test or a grid

A countable family of tests can be replaced by a single test unless
there is an injective grid on which convergence means finiteness of
each horizontal section. The alternatives are mutually exclusive.
The support can have any cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Control

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- A single subset of D suffices to test convergence at x. -/
def OneTest (x : X) (D : Set X) : Prop :=
  ∃ E ⊆ D, ∀ A ⊆ D, Converges x A ↔ (A ∩ E).Finite

/-- A grid of distinct points on which convergence means that
each row meets the set finitely. -/
def RowFiniteTrace (x : X) (D : Set X) : Prop :=
  ∃ e : ℕ × ℕ → X, Injective e ∧ range e ⊆ D ∧
    ∀ A, Converges x (e '' A) ↔ ∀ i, {j | (i, j) ∈ A}.Finite

/-- Each row must meet the single test. But the test cannot contain
an infinite transversal of the rows. -/
theorem OneTest.no_trace (ht : OneTest x D) : ¬ RowFiniteTrace x D := by
  classical
  obtain ⟨E, -, he⟩ := ht
  rintro ⟨e, hi, hs, hr⟩
  have hit (i : ℕ) : ∃ j, e (i, j) ∈ E := by
    by_contra hn
    let A : Set (ℕ × ℕ) := {a | a.1 = i}
    have hf : (e '' A ∩ E).Finite := by
      refine finite_empty.subset ?_
      rintro _ ⟨⟨⟨k, j⟩, hk, rfl⟩, hm⟩
      obtain rfl : k = i := hk
      exact (hn ⟨j, hm⟩).elim
    have hc := (he (e '' A) ((image_subset_range _ _).trans hs)).mpr hf
    exact infinite_univ (((hr A).mp hc i).subset (fun _ _ ↦ rfl))
  choose j hj using hit
  let r (i : ℕ) := (i, j i)
  have hc : Converges x (e '' range r) := by
    refine (hr _).mpr fun i ↦ (finite_singleton (j i)).subset ?_
    rintro k ⟨l, hl⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj hl
    rfl
  have hf := (he _ ((image_subset_range _ _).trans hs)).mp hc
  have hinj : Injective r := fun _ _ he ↦ congrArg Prod.fst he
  refine infinite_range_of_injective (hi.comp hinj) (hf.subset ?_)
  rintro _ ⟨i, rfl⟩
  exact ⟨mem_image_of_mem _ (mem_range_self _), hj i⟩

variable {E : ℕ → Set X}

private theorem oneTest_of_finitely_many (hs : ∀ i, E i ⊆ D)
    (ht : TestedBy x D E) (hf : {i | (E i).Infinite}.Finite) : OneTest x D := by
  let J := {i | (E i).Infinite}
  refine ⟨⋃ i ∈ J, E i, iUnion₂_subset fun i _ ↦ hs i, fun A ha ↦ ⟨fun hc ↦ ?_,
    fun h ↦ (ht A ha).mpr fun i ↦ ?_⟩⟩
  · simp only [inter_iUnion]
    refine hf.biUnion fun i _ ↦ ?_
    exact (ht A ha).mp hc i
  by_cases hi : (E i).Infinite
  · exact h.subset (inter_subset_inter Subset.rfl (subset_iUnion₂_of_subset i hi Subset.rfl))
  exact (not_infinite.mp hi).subset inter_subset_right

private theorem trace_of_infinitely_many (hd : Pairwise (Disjoint on E)) (hs : ∀ i, E i ⊆ D)
    (ht : TestedBy x D E) (hi : {i | (E i).Infinite}.Infinite) : RowFiniteTrace x D := by
  let b := hi.natEmbedding _
  let r (i : ℕ) := (show (E (b i)).Infinite from (b i).property).natEmbedding _
  let e (a : ℕ × ℕ) := (r a.1 a.2).val
  have hm (i j : ℕ) : e (i, j) ∈ E (b i) := (r i j).property
  have row {i j k : ℕ} (h : e (i, j) ∈ E k) : (b i).val = k :=
    by_contra fun hn ↦ disjoint_left.mp (hd hn) (hm i j) h
  have unique {i j l : ℕ} (h : e (i, j) ∈ E (b l)) : i = l :=
    b.injective (Subtype.ext (row h))
  have hinj : Injective e := by
    rintro ⟨i, j⟩ ⟨k, l⟩ he
    obtain rfl : i = k := unique (j := j) (he.symm ▸ hm k l)
    exact Prod.ext rfl ((r i).injective (Subtype.ext he))
  have sub : range e ⊆ D := by
    rintro _ ⟨⟨i, j⟩, rfl⟩
    exact hs _ (hm i j)
  refine ⟨e, hinj, sub, fun A ↦ ?_⟩
  rw [ht _ ((image_subset_range _ _).trans sub)]
  constructor
  · intro hf i
    refine (hf (b i)).of_injOn (f := fun j ↦ e (i, j)) ?_ ?_
    · exact fun j hj ↦ ⟨mem_image_of_mem _ hj, hm _ _⟩
    exact fun _ _ _ _ he ↦ (Prod.mk.inj (hinj he)).2
  intro hf k
  by_contra! hn
  obtain ⟨_, ⟨⟨⟨i, j⟩, -, rfl⟩, hm⟩⟩ := hn.nonempty
  obtain rfl := row hm
  refine hn (((hf i).image (fun j ↦ e (i, j))).subset ?_)
  rintro _ ⟨⟨⟨l, m⟩, hl, rfl⟩, he⟩
  obtain rfl := unique he
  exact ⟨m, hl, rfl⟩

/-- On an arbitrary countably tested support exactly one of the two
descriptions applies. -/
theorem oneTest_or_rowFiniteTrace (h : CountablyTested x D) :
    OneTest x D ∨ RowFiniteTrace x D := by
  obtain ⟨E, hd, hs, ht⟩ := disjoint_of_countablyTested h
  by_cases hi : {i | (E i).Infinite}.Infinite
  · exact .inr (trace_of_infinitely_many hd hs ht hi)
  exact .inl (oneTest_of_finitely_many hs ht (not_infinite.mp hi))

end TopologyByExample.Alpha.Control
