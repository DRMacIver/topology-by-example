/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Positions

/-!
# Finite identifiers and countable responses

A pair consisting of a label and a code recovers a mark. Thus a countable record names
at most countably many finite chains, even though the record of each mark can be infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

namespace Position

/-- The parameters of all the marks of a condition. -/
def parameters (p : Position X) : Record X := ⋃ a ∈ p.marks, a.info

theorem count_parameters (p : Position X) : p.parameters.Countable :=
  p.finite.countable.biUnion fun a _ ↦ a.small_info

/-- Finite data needed to identify a condition. -/
def keys (p : Position X) : Record X := ⋃ a ∈ p.marks, ({pt a.y, code a.data} : Record X)

theorem finite_keys (p : Position X) : p.keys.Finite :=
  p.finite.biUnion fun _ _ ↦ (finite_singleton _).insert _

theorem keys_sub (p : Position X) : p.keys ⊆ p.parameters := by
  refine iUnion₂_mono fun a _ ↦ ?_
  exact insert_subset_insert (singleton_subset_iff.2 (mem_insert _ _))

/-- Positions named by entries of a record. -/
def seen (A : Record X) : Set (Position X) := {p | p.keys ⊆ A}

theorem count_seen {A : Record X} (ha : A.Countable) : (seen A).Countable := by
  let S : Set (Mark X) := Mark.key ⁻¹' (A ×ˢ A)
  have hs : S.Countable := (ha.prod ha).preimage_of_injOn Mark.key_injective.injOn
  have hm : MapsTo marks (seen A) {s | s.Finite ∧ s ⊆ S} := by
    intro p hp
    refine ⟨p.finite, fun a h ↦ ?_⟩
    exact ⟨hp (mem_iUnion₂.mpr ⟨a, h, mem_insert _ _⟩),
      hp (mem_iUnion₂.mpr ⟨a, h, mem_insert_of_mem _ rfl⟩)⟩
  exact hm.countable_of_injOn marks_injective.injOn (countable_ofPred_finite_subset hs)

theorem region_under {A : Record X} (p : Position X) (h : p.parameters ⊆ A)
    {B} (hb : B ∈ regions A) : ∃ E ∈ regions A, ∀ m ∈ p.marks, E ≤ m.y.future := by
  by_cases hn : p.marks.Nonempty
  · obtain ⟨m, hm, hmax⟩ := Set.exists_max_image _ (fun m : Mark X ↦ m.y.index) p.finite hn
    have he : m.y ∈ labels A := h (mem_iUnion₂.mpr ⟨m, hm, mem_insert _ _⟩)
    refine ⟨m.y.future, Or.inr (mem_image_of_mem _ he), fun n hn ↦ ?_⟩
    rcases before_or_eq hn hm (hmax n hn) with h | rfl
    · exact m.y.sub.trans h.2
    exact le_rfl
  exact ⟨B, hb, fun m hm ↦ (hn ⟨m, hm⟩).elim⟩

end Position

end TopologyByExample.PfaCharacter
