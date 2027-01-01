/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Scale
public import TopologyByExample.Spaces.LeafBundle013

/-!
# Finite plays with an ordinal bound

The adversary decreases an ordinal and announces a finite bound,
then receives a threshold and names at most that many labels above
it. Retain only cells having every requested label. The ordinal
decreases ensure that every play is finite. Strategies can be run
in parallel within the same ordinal budget.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix

/-- Retain the cells carrying all labels in a given finite set. -/
def cut (s : ℕ → Set D) (C : Set D) (F : Finset ℕ) : Set D :=
  {z ∈ C | ∀ n ∈ F, z ∈ s n}

/-- The adversary can obtain the end condition Q starting on C
with ordinal budget α. -/
def Spoil (s : ℕ → Set D) (Q : Set D → Prop) (α : Ordinal.{0}) (C : Set D) : Prop :=
  Q C ∨ ∃ γ : Iio α, ∃ m : ℕ, ∀ N : ℕ, ∃ F : Finset ℕ, F.card ≤ m ∧
    (∀ n ∈ F, N ≤ n) ∧ Spoil s Q γ.val (cut s C F)
termination_by α
decreasing_by exact γ.property

variable {s : ℕ → Set D} {P Q : Set D → Prop} {α β : Ordinal.{0}} {A B C : Set D}

/-- The end condition is already satisfied. -/
theorem Spoil.done (h : P C) : Spoil s P α C := by
  rw [Spoil]
  exact .inl h

/-- Enlarging the ordinal leaves a winning strategy intact. -/
theorem Spoil.mono (h : Spoil s P α C) (ha : α ≤ β) : Spoil s P β C := by
  rw [Spoil] at h ⊢
  exact h.imp_right fun ⟨⟨γ, hg⟩, hh⟩ ↦ ⟨⟨γ, hg.trans_le ha⟩, hh⟩

/-- Starting with fewer cells only helps a decreasing end condition. -/
theorem Spoil.subset (h : Spoil s P α C) (hp : Antitone P) (ha : A ⊆ C) :
    Spoil s P α A := by
  induction α using WellFoundedLT.induction generalizing C A with
  | ind α ih =>
    rw [Spoil] at h ⊢
    rcases h with h | ⟨⟨γ, hg⟩, m, hh⟩
    · exact .inl (hp ha h)
    refine .inr ⟨⟨γ, hg⟩, m, fun N ↦ ?_⟩
    obtain ⟨F, hf, he, hs⟩ := hh N
    exact ⟨F, hf, he, ih γ hg hs fun _ hz ↦ ⟨ha hz.1, hz.2⟩⟩

/-- Implication between end conditions is needed only on subsets
of the starting set. -/
theorem Spoil.weaken (h : Spoil s P α C) (hq : ∀ A ⊆ C, P A → Q A) :
    Spoil s Q α C := by
  induction α using WellFoundedLT.induction generalizing C with
  | ind α ih =>
    rw [Spoil] at h ⊢
    rcases h with h | ⟨⟨γ, hg⟩, m, hh⟩
    · exact .inl (hq _ Subset.rfl h)
    refine .inr ⟨⟨γ, hg⟩, m, fun N ↦ ?_⟩
    obtain ⟨F, hf, he, hs⟩ := hh N
    exact ⟨F, hf, he, ih γ hg hs fun A ha ↦ hq A (ha.trans (sep_subset _ _))⟩

/-- Run two strategies in parallel. Add the finite bounds and take
the larger of the two decreased budgets. -/
theorem Spoil.both (hp : Antitone P) (hq : Antitone Q) (h : Spoil s P α C)
    (h' : Spoil s Q α C) : Spoil s (fun A ↦ P A ∧ Q A) α C := by
  induction α using WellFoundedLT.induction generalizing C with
  | ind α ih =>
    by_cases h₁ : P C
    · exact h'.weaken fun _ ha hh ↦ ⟨hp ha h₁, hh⟩
    by_cases h₂ : Q C
    · exact h.weaken fun _ ha hh ↦ ⟨hh, hq ha h₂⟩
    rw [Spoil] at h h' ⊢
    obtain ⟨γ, m, hm⟩ := h.resolve_left h₁
    obtain ⟨δ, m', hm'⟩ := h'.resolve_left h₂
    have hl : max γ.val δ.val < α := max_lt γ.property δ.property
    refine .inr ⟨⟨_, hl⟩, m + m', fun N ↦ ?_⟩
    obtain ⟨F, hf, he, hs⟩ := hm N
    obtain ⟨G, hg, he', ht⟩ := hm' N
    refine ⟨F ∪ G, (Finset.card_union_le _ _).trans (Nat.add_le_add hf hg),
      fun n hn ↦ (Finset.mem_union.mp hn).elim (he n) (he' n), ih _ hl ?_ ?_⟩
    · exact (hs.mono (le_max_left _ _)).subset hp
        fun _ hz ↦ ⟨hz.1, fun n hn ↦ hz.2 n (Finset.mem_union_left _ hn)⟩
    exact (ht.mono (le_max_right _ _)).subset hq
      fun _ hz ↦ ⟨hz.1, fun n hn ↦ hz.2 n (Finset.mem_union_right _ hn)⟩

/-- Run any finite number of strategies at the same cost. -/
theorem Spoil.parallel (Q : ℕ → Set D → Prop) (hq : ∀ i, Antitone (Q i))
    (h : ∀ i, Spoil s (Q i) α C) (k : ℕ) :
    Spoil s (fun A ↦ ∀ i ≤ k, Q i A) α C := by
  induction k with
  | zero => simpa only [Nat.le_zero, forall_eq] using h 0
  | succ k ih =>
    have hl : Antitone (fun A ↦ ∀ i ≤ k, Q i A) := fun _ _ ha hp i hi ↦ hq i ha (hp i hi)
    exact (ih.both hl (hq (k + 1)) (h (k + 1))).weaken fun _ _ ⟨ha, hb⟩ i hi ↦
      (Nat.le_succ_iff.mp hi).elim (ha i) (fun e ↦ e.symm ▸ hb)

/-- To eliminate all cells off B is to force the end set inside B. -/
theorem spoil_sdiff :
    Spoil s (· ⊆ ∅) α (C \ B) ↔ Spoil s (· ⊆ B) α C := by
  induction α using WellFoundedLT.induction generalizing C with
  | ind α ih =>
    rw [Spoil, Spoil]
    refine or_congr (subset_empty_iff.trans sdiff_eq_empty) (exists_congr fun γ ↦
      exists_congr fun _ ↦ forall_congr' fun _ ↦ exists_congr fun F ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_)
    have he : cut s (C \ B) F = cut s C F \ B := by
      ext z
      exact ⟨fun h ↦ ⟨⟨h.1.1, h.2⟩, h.1.2⟩, fun h ↦ ⟨⟨h.1.1, h.2⟩, h.1.2⟩⟩
    rw [he]
    exact ih γ.val γ.property

/-- Eliminate two complementary parts in parallel. -/
theorem spoil_parts (h : Spoil s (· ⊆ ∅) α (C \ B)) (h' : Spoil s (· ⊆ ∅) α (C ∩ B)) :
    Spoil s (· ⊆ ∅) α C := by
  have he : C ∩ B = C \ Bᶜ := by simp
  rw [he] at h'
  have hs := (spoil_sdiff.mp h).both (fun _ _ h₁ h₂ ↦ h₁.trans h₂)
    (fun _ _ h₁ h₂ ↦ h₁.trans h₂) (spoil_sdiff.mp h')
  exact hs.weaken fun _ _ ⟨ha, hb⟩ _ hz ↦ (hb hz (ha hz)).elim

variable {δ : Scale}

/-- Richness means that each game has a defence above any
prescribed standard row. -/
def Rich (δ : Scale) (s : ℕ → Set D) (C : Set D) : Prop :=
  ∀ k (α : Iio δ.bound), ¬ Spoil s (· ⊆ ∅) α.val {z ∈ C | k ≤ z.1}

/-- Enlarge the starting set of a successful defence. -/
theorem Rich.mono (h : Rich δ s C) (ha : C ⊆ A) : Rich δ s A :=
  fun k d hs ↦ h k d (hs.subset (fun _ _ h₁ h₂ ↦ h₁.trans h₂) fun _ hz ↦ ⟨ha hz.1, hz.2⟩)

/-- Rich sets are nonempty. -/
theorem Rich.nonempty (h : Rich δ s C) : C.Nonempty := by
  by_contra hn
  exact h 0 ⟨1, δ.one_lt⟩ (.done fun z hz ↦ (hn ⟨z, hz.1⟩).elim)

/-- The non-rich sets form an ideal. -/
theorem Rich.union (ha : ¬ Rich δ s A) (hb : ¬ Rich δ s B) : ¬ Rich δ s (A ∪ B) := by
  unfold Rich at ha hb
  push Not at ha hb
  obtain ⟨i, d, hd⟩ := ha
  obtain ⟨j, e, he⟩ := hb
  intro h
  have hl : max d.val e.val < δ.bound := max_lt d.property e.property
  apply h (max i j) ⟨_, hl⟩
  apply spoil_parts (B := B)
  · apply (hd.mono (le_max_left _ _)).subset (fun _ _ h₁ h₂ ↦ h₁.trans h₂)
    exact fun z hz ↦ ⟨hz.1.1.resolve_right hz.2, (le_max_left _ _).trans hz.1.2⟩
  apply (he.mono (le_max_right _ _)).subset (fun _ _ h₁ h₂ ↦ h₁.trans h₂)
  exact fun z hz ↦ ⟨hz.2, (le_max_right _ _).trans hz.1.2⟩

end TopologyByExample.Alpha.Overlap
