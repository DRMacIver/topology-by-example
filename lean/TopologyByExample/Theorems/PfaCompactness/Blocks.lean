/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Hulls
public import TopologyByExample.Spaces.OmegaOne

/-!
# Successive countable blocks of an uncountable free sequence

Allocate the blocks recursively above all earlier terms. At each cut the closures
of the initial blocks and of the remaining blocks are disjoint. Each block is
right separated. This description works uniformly at successor and limit stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff.FreeTower

local notation "Ω" => OrdinalCombinatorics.OmegaOne

private theorem index_blocks :
    ∃ t : OmegaOne → ℕ → Ω, (∀ α, StrictMono (t α)) ∧
      ∀ α β, α < β → ∀ i j, t α i < t β j := by
  have : NoMaxOrder Ω := by
    refine ⟨fun i ↦ ?_⟩
    obtain ⟨j, hj⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_singleton i)
    exact ⟨j, hj (mem_singleton i)⟩
  have step (α : OmegaOne) (prev : ∀ β < α, ℕ → Ω) :
      ∃ u : ℕ → Ω, StrictMono u ∧ ∀ β (h : β < α), ∀ i j, prev β h i < u j := by
    have := (OmegaOne.countable_Iio α).to_subtype
    obtain ⟨a, ha⟩ := OrdinalCombinatorics.exists_bound_of_countable
      (countable_iUnion fun β : Iio α ↦ countable_range (prev β.val β.property))
    obtain ⟨u, hu, rfl⟩ := Nat.exists_strictMono' a
    refine ⟨u, hu, fun β h i j ↦ lt_of_lt_of_le ?_ (hu.monotone (Nat.zero_le j))⟩
    exact ha (mem_iUnion.mpr ⟨⟨β, h⟩, mem_range_self i⟩)
  let t : OmegaOne → ℕ → Ω := wellFounded_lt.fix fun α prev ↦ (step α prev).choose
  have ht (α : OmegaOne) :
      StrictMono (t α) ∧ ∀ β < α, ∀ i j, t β i < t α j := by
    have hfix : t α = (step α fun β _ ↦ t β).choose := wellFounded_lt.fix_eq _ α
    rw [hfix]
    exact (step α fun β _ ↦ t β).choose_spec
  exact ⟨t, fun α ↦ (ht α).1, fun α β h ↦ (ht β).2 α h⟩

variable {X : Type*} [TopologicalSpace X]

/-- A family of countable right-separated blocks with disjoint closures at every cut. -/
structure Blocks (X : Type*) [TopologicalSpace X] where
  /-- Sequence in each block. -/
  point : OmegaOne → ℕ → X
  /-- Each term avoids the closure of later terms. -/
  separated : ∀ α i, point α i ∉ closure (point α '' Ioi i)
  /-- At a cut, the two closures are disjoint. -/
  cut : ∀ α, Disjoint (closure (⋃ β ≤ α, range (point β))) (closure (⋃ β > α, range (point β)))

namespace Blocks

/-- Every uncountable free sequence admits such blocks. -/
theorem of_free {x : Ω → X} (hx : IsFreeSeq x) : Nonempty (Blocks X) := by
  obtain ⟨t, hm, ht⟩ := index_blocks
  refine ⟨fun α ↦ x ∘ t α, fun α i h ↦ ?_, fun α ↦ ?_⟩
  · apply disjoint_left.mp (hx (t α (i + 1)))
      (subset_closure (mem_image_of_mem x (show t α i ∈ Iio (t α (i + 1))
        from hm α (Nat.lt_succ_self _))))
    refine closure_mono ?_ h
    rintro _ ⟨j, hj, rfl⟩
    exact ⟨_, (hm α).monotone (show i + 1 ≤ j from hj), rfl⟩
  · apply (hx (t (Order.succ α) 0)).mono (closure_mono ?_) (closure_mono ?_)
    · intro y hy
      obtain ⟨β, hβ, i, rfl⟩ := mem_iUnion₂.mp hy
      exact ⟨_, ht β _ (hβ.trans_lt (Order.lt_succ _)) i 0, rfl⟩
    · intro y hy
      obtain ⟨β, hβ, i, rfl⟩ := mem_iUnion₂.mp hy
      have h : Order.succ α ≤ β := Order.succ_le_of_lt hβ
      refine ⟨t β i, ?_, rfl⟩
      rcases h.eq_or_lt with rfl | h'
      · exact (hm _).monotone (Nat.zero_le i)
      · exact (ht _ _ h' 0 i).le

variable (B : Blocks X)

/-- Closure of the blocks through a given index. -/
def initial (α : OmegaOne) := closure (⋃ β ≤ α, range (B.point β))

/-- Closure of all strictly later blocks. -/
def tail (α : OmegaOne) := closure (⋃ β > α, range (B.point β))

/-- Points of the initial closure lying in every earlier tail. -/
def layer (α : OmegaOne) := B.initial α ∩ ⋂ β < α, B.tail β

/-- Initial closures increase. -/
theorem mono : Monotone B.initial := fun _ _ h ↦
  closure_mono (iUnion₂_subset fun β hβ _ hy ↦ mem_iUnion₂.mpr ⟨β, hβ.trans h, hy⟩)

/-- Tail closures decrease. -/
theorem anti : Antitone B.tail := fun _ _ h ↦
  closure_mono (iUnion₂_subset fun β hβ _ hy ↦ mem_iUnion₂.mpr ⟨β, h.trans_lt hβ, hy⟩)

/-- The initial and tail closures are disjoint. -/
theorem disjoint (α : OmegaOne) : Disjoint (B.initial α) (B.tail α) := B.cut α

/-- The corresponding block belongs to the layer, even at a limit index. -/
theorem range_subset_layer (α : OmegaOne) : range (B.point α) ⊆ B.layer α :=
  fun _ h ↦ ⟨subset_closure (mem_iUnion₂.mpr ⟨α, le_rfl, h⟩), mem_iInter₂.mpr fun _ hβ ↦
    subset_closure (mem_iUnion₂.mpr ⟨α, hβ, h⟩)⟩

/-- Both sides of any cut together cover all the initial closures. -/
theorem initial_subset (α β : OmegaOne) : B.initial α ⊆ B.initial β ∪ B.tail β := by
  refine closure_minimal (iUnion₂_subset fun γ _ ↦ ?_) (isClosed_closure.union isClosed_closure)
  rcases le_or_gt γ β with h | h
  · exact fun _ hy ↦ Or.inl (subset_closure (mem_iUnion₂.mpr ⟨γ, h, hy⟩))
  · exact fun _ hy ↦ Or.inr (subset_closure (mem_iUnion₂.mpr ⟨γ, h, hy⟩))

end Blocks

end TopologyByExample.CompactHausdorff.FreeTower
