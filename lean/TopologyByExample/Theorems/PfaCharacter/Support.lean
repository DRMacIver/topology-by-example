/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Record

/-!
# Closing a countable set under the decisions

One step of closure involves countably many tests, lengths and regions. It is enough
to include the decision sets for finite fragments of the data.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X]

/-- Collect enough labels and tests for one step of closure. -/
theorem support_exists (h : NoSingleton X) (A : Record X) (ha : A.Countable) :
    ∃ B : Record X, B.Countable ∧ Supports A B := by
  classical
  have : Countable (regions A) := count_regions ha
  have : Countable (tests A) := count_tests ha
  have : Countable (labels A) := count_labels ha
  have aux (E : regions A) (R : tests A) (n : ℕ) :
      ∃ y : Label X, y.base ≤ E.val ∧ ∃ S : Set (Label X),
        S.Countable ∧ Decided R.val n y.base S := by
    obtain ⟨Q, hq, S, hs, hd⟩ := decide E.val R.val n
    obtain ⟨y, hy, _⟩ := h.label Q (Classical.arbitrary _)
    exact ⟨y, hy.trans_le hq, S, hs, hy.symm ▸ hd⟩
  choose y hy S hs hd using aux
  let B : Record X := ⋃ E, ⋃ R, ⋃ n, pt '' insert (y E R n) (S E R n)
  let C : Record X := ⋃ R : tests A, ⋃ z : labels A, {test (after R.val z.val)}
  have hb : B.Countable := countable_iUnion fun E ↦ countable_iUnion fun R ↦
    countable_iUnion fun n ↦ ((hs E R n).insert _).image _
  have hc : C.Countable := countable_iUnion fun _ ↦ countable_iUnion fun _ ↦
    countable_singleton _
  refine ⟨B ∪ C, hb.union hc, ⟨?_, ?_⟩⟩
  · intro R hr z hz
    exact Or.inr (mem_iUnion.mpr ⟨⟨R, hr⟩, mem_iUnion.mpr ⟨⟨z, hz⟩, rfl⟩⟩)
  intro E he R hr n
  let i : regions A := ⟨E, he⟩
  let j : tests A := ⟨R, hr⟩
  have hsub : insert (y i j n) (S i j n) ⊆ labels (B ∪ C) := by
    intro z hz
    exact Or.inl (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j,
      mem_iUnion.mpr ⟨n, mem_image_of_mem _ hz⟩⟩⟩)
  exact ⟨_, Or.inl ⟨y i j n, hsub (mem_insert _ _), rfl⟩, hy i j n,
    S i j n, (subset_insert _ _).trans hsub, hd i j n⟩

omit [CompactSpace X] [T2Space X] [CountablyTightSpace X] in
theorem Supports.of_finite {A : Record X} (h : ∀ F : Record X, F.Finite → F ⊆ A → Supports F A) :
    Supports A A := by
  have pair {R y} (hr : R ∈ tests A) (hy : y ∈ labels A) :
      Supports {test R, pt y} A :=
    h _ ((finite_singleton _).insert _) (insert_subset hr (singleton_subset_iff.2 hy))
  refine ⟨fun R hr y hy ↦ (pair hr hy).tails R (mem_insert _ _) y
    (mem_insert_of_mem _ rfl), ?_⟩
  rintro _ (⟨y, hy, rfl⟩ | ⟨y, hy, rfl⟩) R hr n
  · exact (pair hr hy).choices _ (.inl ⟨y, mem_insert_of_mem _ rfl, rfl⟩) _ (mem_insert _ _) n
  exact (pair hr hy).choices _ (.inr ⟨y, mem_insert_of_mem _ rfl, rfl⟩) _ (mem_insert _ _) n

end TopologyByExample.PfaCharacter
