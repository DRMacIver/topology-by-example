/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompatibility.Disjoint

/-!
# A powerset ordered by productivity

Each subset E of a set of size two to the continuum determines
a compact fourth-gap space. A countable partner tests each individual
membership question. Even against an arbitrary partner the test on
E reduces to its singleton tests together with the empty-set test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Compatibility

open Companion CompactSum CardinalCharacteristics

universe u

/-- A system recovering the entire powerset from α₄ products. -/
structure Powerset {U : Type} (X : Set U → Type) (Y : U → Type)
    [∀ E, TopologicalSpace (X E)] [∀ i, TopologicalSpace (Y i)] : Prop where
  /-- Every subset gives a compactum in the fourth gap. -/
  fourth : ∀ E, Fourth (X E)
  /-- Each individual membership question is tested by a countable space. -/
  countable : ∀ i, Arity.Witness (Y i)
  /-- The product criterion is pairwise disjointness below the continuum. -/
  products : ∀ (J : Type) (F : J → Set U),
    Space .four (∀ j, X (F j)) ↔ #J < 𝔠 ∧ Pairwise (Disjoint on F)
  /-- A failed product with the i-th test means membership of i. -/
  detects : ∀ i E, Space .four (Y i × X E) ↔ i ∉ E
  /-- For any partner, testing E reduces to the empty set and the singletons in E. -/
  tests : ∀ (Z : Type u) [TopologicalSpace Z] (E : Set U), Space .four (Z × X E) ↔
    Space .four (Z × X ∅) ∧ ∀ i ∈ E, Space .four (Z × X {i})

variable {U : Type}

/-- Two to the continuum many independent membership tests. -/
theorem powerset (h : pseudoIntersectionNumber = 𝔠) (hu : #U ≤ 2 ^ 𝔠) :
    ∃ (X : Set U → Type) (Y : U → Type) (_ : ∀ E, TopologicalSpace (X E))
      (_ : ∀ i, TopologicalSpace (Y i)), Powerset.{u} X Y := by
  obtain ⟨Y, K, t, s, hw, hp, ht⟩ := paired h (option_bound hu) (active U)
  have hk (i) := (hw i).2.1
  refine ⟨Block K, fun i ↦ Y (some i), fun _ ↦ inferInstance, fun _ ↦ t _,
    fun E ↦ ?_, fun i ↦ (hw _).1, fun _ ↦ block_product hk hp, fun i E ↦ ?_, fun Z _ E ↦ ?_⟩
  · have : Nonempty (marked E) := ⟨none, none_mem _⟩
    exact sum ((mk_set_le _).trans (option_bound hu)) (fun a ↦ hk a)
  · rw [block_tests hk]
    have he (j) := (Alpha.space_iff (k := .four) (Homeomorph.prodComm (Y (some i)) (K j))).trans
      (ht j (some i))
    refine ⟨fun ⟨_, hf⟩ hi ↦ (he _).mp (hf i hi) (Option.some_ne_none _) rfl,
      fun hi ↦ ⟨(he _).mpr fun hn ↦ (hn rfl).elim, fun j hj ↦ (he _).mpr fun _ hj' ↦ ?_⟩⟩
    exact hi ((Option.some.inj hj') ▸ hj)
  rw [block_tests hk E Z, block_tests hk ∅ Z]
  refine ⟨fun ⟨hn, ht⟩ ↦ ⟨⟨hn, fun _ ↦ nofun⟩,
    fun i hi ↦ (block_tests hk _ _).mpr ⟨hn, ?_⟩⟩, fun ⟨⟨hn, _⟩, ht⟩ ↦ ⟨hn, ?_⟩⟩
  · intro j hj
    exact ht j ((show j = i from hj).symm ▸ hi)
  exact fun i hi ↦ ((block_tests hk _ _).mp (ht i hi)).2 i rfl

variable {X : Set U → Type} {Y : U → Type} [∀ E, TopologicalSpace (X E)]
  [∀ i, TopologicalSpace (Y i)]

/-- Two of the compacta have α₄ product precisely for disjoint labels. -/
theorem Powerset.disjoint (h : Powerset X Y) (E F : Set U) :
    Space .four (X E × X F) ↔ Disjoint E F := by
  let g (n : Fin 2) := if n.val = 0 then E else F
  have he : Pairwise (Disjoint on g) ↔ Disjoint E F := by
    refine ⟨fun ht ↦ ht (show (0 : Fin 2) ≠ 1 by decide), fun hd i j hn ↦ ?_⟩
    fin_cases i <;> fin_cases j
    · exact (hn rfl).elim
    · exact hd
    · exact hd.symm
    exact (hn rfl).elim
  exact (Alpha.space_iff (Homeomorph.piFinTwo fun k ↦ X (g k))).symm.trans
    ((h.products _ g).trans
      ((and_iff_right (mk_le_aleph0.trans_lt aleph0_lt_continuum)).trans he))

/-- Inclusion is exactly reverse inclusion of the classes of successful partners. -/
theorem Powerset.subset_iff (h : Powerset.{0} X Y) (E F : Set U) :
    E ⊆ F ↔ ∀ (Z : Type) [TopologicalSpace Z], Space .four (Z × X F) → Space .four (Z × X E) := by
  constructor
  · intro hs Z _ hz
    obtain ⟨he, ht⟩ := (h.tests Z F).mp hz
    exact (h.tests Z E).mpr ⟨he, fun i hi ↦ ht i (hs hi)⟩
  intro ht i hi
  by_contra hn
  exact (h.detects i E).mp (ht _ ((h.detects i F).mpr hn)) hi

end TopologyByExample.Alpha.Compatibility
