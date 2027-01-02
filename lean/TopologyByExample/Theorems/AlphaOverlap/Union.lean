/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Comparison
public import TopologyByExample.Theorems.AlphaOverlap.Labels

/-!
# Disjoint unions of hereditary families

Assign a disjoint infinite block of labels to each family. If the
union is persistent at an infinite ordinal, the embedding theorem
gives an infinite subset on which every pair is allowed. All these
labels must lie in the same block.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

variable {κ : Ordinal.{0}} {ι : Type*} {T : ι → Family} {c : ι → ℕ}

/-- The index of a label within its block. -/
def slot (n : ℕ) := (Nat.unpair n).2

/-- Families on disjoint blocks of labels. -/
def blockUnion (c : ι → ℕ) (T : ι → Family) : Family := fun F ↦
  F = ∅ ∨ ∃ i, (∀ n ∈ F, (Nat.unpair n).1 = c i) ∧ T i (F.image slot)

/-- A union on disjoint blocks remains hereditary. -/
theorem blockUnion_antitone (c : ι → ℕ) (ht : ∀ i, Antitone (T i)) :
    Antitone (blockUnion c T) := by
  rintro F G h (rfl | ⟨i, hi, he⟩)
  · exact .inl (Finset.eq_empty_of_forall_notMem fun _ hi ↦ Finset.notMem_empty _ (h hi))
  exact .inr ⟨i, fun _ hi' ↦ hi _ (h hi'), ht i (Finset.image_subset_image h) he⟩

/-- Each component contributes its full persistent lower bound. -/
theorem persistent_blockUnion (c : ι → ℕ) (i : ι) (h : Lower (T i) univ κ) :
    Persistent (blockUnion c T) κ := by
  let b := Nat.pair (c i)
  have hb : Injective b := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  refine ⟨_, infinite_range_of_injective hb, ?_⟩
  intro N hn hi β hl hr
  refine h _ (subset_univ _) (hi.preimage hn) β hl (hr.pullback hb ?_)
  rintro F ⟨hf, hF⟩
  refine ⟨?_, .inr ⟨i, ?_, ?_⟩⟩
  · intro n hn
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hn
    exact hf hj
  · intro n hn
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hn
    simp [b]
  have he : slot ∘ b = id := by ext n; simp [slot, b]
  simpa only [Finset.image_image, he, Finset.image_id] using hF

private theorem pairs {R : Family} {M : Set ℕ} (hi : M.Infinite) (hr : Antitone R)
    (h0 : R ∅) (h : Lower R M κ) (hk : ω ≤ κ) :
    ∃ N ⊆ M, N.Infinite ∧ ∀ n ∈ N, ∀ m ∈ N, R {n, m} := by
  let S (F : Finset ℕ) := F.card ≤ 2
  have hs : Antitone S := fun _ _ h h' ↦ (Finset.card_le_card h).trans h'
  have hb : NerveRank κ S := by
    refine ⟨fun F ↦ ((2 - F.card : ℕ) : Ordinal.{0}), ?_, ?_⟩
    · simpa using (Ordinal.natCast_lt_omega0 2).le.trans hk
    intro F G he hg
    have hh := Finset.card_lt_card he
    change G.card ≤ 2 at hg
    exact Nat.cast_lt.mpr (by omega)
  obtain ⟨b, hb, hm, he⟩ := h.embeds hi hr h0 hs hb
  refine ⟨_, hm, infinite_range_of_injective hb.injective, ?_⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
  simpa using he {i, j} Finset.card_le_two

private theorem rank_block {N : Set ℕ} (hc : Injective c) {i : ι}
    (hm : ∀ n ∈ N, (Nat.unpair n).1 = c i) (hr : NerveRank κ (T i)) :
    NerveRank κ (within (blockUnion c T) N) := by
  obtain ⟨r, hb, hd⟩ := hr
  have hinj : InjOn slot N := by
    intro n hn m hm' he
    have hh : Nat.unpair n = Nat.unpair m := Prod.ext ((hm n hn).trans (hm m hm').symm) he
    exact (Nat.pair_unpair n).symm.trans ((congrArg (uncurry Nat.pair) hh).trans
      (Nat.pair_unpair m))
  refine ⟨fun F ↦ r (F.image slot), by simpa using hb, ?_⟩
  rintro F G he ⟨hg, h⟩
  obtain ⟨n, hn, -⟩ := Finset.exists_of_ssubset he
  refine hd _ _ ⟨Finset.image_subset_image he.1, ?_⟩ ?_
  · intro hs
    have hu := Finset.card_le_card hs
    rw [Finset.card_image_of_injOn (hinj.mono hg)] at hu
    exact (Finset.card_lt_card he).not_ge (hu.trans Finset.card_image_le)
  rcases h with rfl | ⟨j, hj, hh⟩
  · exact (Finset.notMem_empty n hn).elim
  obtain rfl := hc ((hj _ hn).symm.trans (hm _ (hg hn)))
  exact hh

/-- At an infinite persistent level, some component has at least
that much rank. -/
theorem blockUnion_bound {α : ι → Ordinal.{0}} (hc : Injective c)
    (ht : ∀ i, Antitone (T i)) (hr : ∀ i, NerveRank (α i) (T i))
    (hk : ω ≤ κ) (h : Persistent (blockUnion c T) κ) : ∃ i, κ ≤ α i := by
  obtain ⟨M, hi, hm⟩ := h
  obtain ⟨N, hn, hN, he⟩ := pairs hi (blockUnion_antitone c ht) (.inl rfl) hm hk
  obtain ⟨n, hh⟩ := hN.nonempty
  have pair (m : ℕ) (hx : m ∈ N) : ∃ i, (Nat.unpair n).1 = c i ∧ (Nat.unpair m).1 = c i := by
    rcases he n hh m hx with he | ⟨i, hi, -⟩
    · exact ((Finset.insert_nonempty _ _).ne_empty he).elim
    exact ⟨i, hi _ (Finset.mem_insert_self _ _),
      hi _ (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))⟩
  obtain ⟨i, hi, -⟩ := pair n hh
  have hf (m : ℕ) (hx : m ∈ N) : (Nat.unpair m).1 = c i := by
    obtain ⟨j, hj, hm⟩ := pair m hx
    exact hm.trans (hj.symm.trans hi)
  exact ⟨i, le_of_not_gt fun h ↦ hm N hn hN _ h (rank_block hc hf (hr i))⟩

end TopologyByExample.Alpha.Overlap
