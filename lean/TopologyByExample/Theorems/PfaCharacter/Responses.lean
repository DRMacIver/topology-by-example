/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Rounds

/-!
# Conditions named during the game

Every finite set of data in the union occurs at a single finite stage. Consequently the
record is closed under decisions, and any finite list compiled from it can be replayed
using a condition that has occurred in one of the countable responses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

open Position

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X]
  {hx : NoSingleton X} {A : Record X} {D : ℕ → Set (Position X)}

private theorem at_round {F : Record X} (hf : F.Finite) (hs : F ⊆ total hx A D) (n : ℕ) :
    ∃ k ≥ n, F ⊆ round hx A D k := by
  have he : ∀ x : F, ∃ k, x.val ∈ round hx A D k := fun x ↦ mem_iUnion.1 (hs x.property)
  choose i hi using he
  have : Finite F := hf
  obtain ⟨j, hj⟩ := (finite_range i).bddAbove
  refine ⟨max n j, le_max_left _ _, fun x h ↦ ?_⟩
  let y : F := ⟨x, h⟩
  exact round_mono hx A D ((hj (mem_range_self y)).trans (le_max_right _ _)) (hi y)

private theorem sub_total {F : Record X} (hf : F.Finite) (hs : F ⊆ total hx A D) (i : ℕ) :
    choices hx F ∪ requests (D i) F ⊆ total hx A D := by
  obtain ⟨k, hik, hk⟩ := at_round hf hs i
  intro z hz
  apply mem_iUnion.2
  refine ⟨k + 1, ?_⟩
  rw [round]
  refine Or.inr (mem_iUnion₂.2 ⟨F, ⟨hf, hk⟩, ?_⟩)
  exact hz.imp_right fun h ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hik), h⟩

theorem support_total (hx : NoSingleton X) (A : Record X) (D : ℕ → Set (Position X)) :
    Supports (total hx A D) (total hx A D) :=
  Supports.of_finite fun _ hf hs ↦ (choices_spec hx hf).2.mono
    (subset_union_left.trans (sub_total hf hs 0))

theorem option_total {p : Position X} (hp : p.keys ⊆ total hx A D) (i : ℕ) :
    options (D i) p ∈ tests (total hx A D) :=
  sub_total p.finite_keys hp i (Or.inr (option_request Subset.rfl))

theorem witness_total {p : Position X} (hp : p.keys ⊆ total hx A D) (i : ℕ)
    {l : List (Label X)} (hl : ∀ y ∈ l, y ∈ labels (total hx A D)) :
    (witness (D i) p l).parameters ⊆ total hx A D := by
  let F : Record X := p.keys ∪ pt '' {y | y ∈ l}
  have hf : F.Finite := p.finite_keys.union (l.finite_toSet.image _)
  have hs : F ⊆ total hx A D := union_subset hp (image_subset_iff.mpr fun y hy ↦ hl y hy)
  exact (witness_request (F := F) subset_union_left
    (fun _ h ↦ Or.inr (mem_image_of_mem _ h))).trans
      (subset_union_right.trans (sub_total hf hs i))

theorem in_reply {p : Position X} (h : p.parameters ⊆ total hx A D) :
    p ∈ ⋃ k : ℕ, reply hx A ((List.range (k + 1)).map D) := by
  obtain ⟨k, _, hk⟩ := at_round p.finite_keys (p.keys_sub.trans h) 0
  apply mem_iUnion.mpr
  refine ⟨k, ?_⟩
  rw [reply_eq]
  exact hk.trans (round_mono hx A D (Nat.le_succ k))

end TopologyByExample.PfaCharacter
