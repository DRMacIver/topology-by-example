/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Game
public import TopologyByExample.Theorems.AlphaOverlap.Diagonal

/-!
# Fixing one move over an infinite reservoir

Suppose that for every infinite choice of indices from L, the adversary
can force the final cells inside the selected union. On a nonempty set
we can fix the first move, at the cost of removing from consideration
the cells covered by finitely many extra rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix

/-- The union of the sets with the given indices. -/
def portion (t : ℕ → Set D) (J : Set ℕ) := ⋃ n ∈ J, t n

/-- Enlarge the set of indices in a subunion. -/
theorem portion_mono (t : ℕ → Set D) : Monotone (portion t) := by
  intro I J hi z hz
  obtain ⟨n, hn, hz⟩ := mem_iUnion₂.mp hz
  exact mem_iUnion₂.mpr ⟨n, hi hn, hz⟩

/-- Subunions distribute over unions of index sets. -/
theorem portion_union (t : ℕ → Set D) (A B : Set ℕ) :
    portion t (A ∪ B) = portion t A ∪ portion t B := by
  ext z
  simp only [portion, mem_iUnion, mem_union]
  exact ⟨fun ⟨i, h, hi⟩ ↦ h.elim (fun ha ↦ .inl ⟨i, ha, hi⟩)
    (fun hb ↦ .inr ⟨i, hb, hi⟩), fun h ↦ h.elim
      (fun ⟨i, ha, hi⟩ ↦ ⟨i, .inl ha, hi⟩) (fun ⟨i, hb, hi⟩ ↦ ⟨i, .inr hb, hi⟩)⟩

open Cardinal
open scoped Ordinal

variable {s t : ℕ → Set D} {L : Set ℕ} {C : Set D} {α : Ordinal.{0}}

/-- Enlarge the set of indices whose union is being forced. -/
theorem spoil_monotone (s t : ℕ → Set D) (α : Ordinal.{0}) (C : Set D) :
    Monotone fun J ↦ Spoil s (· ⊆ portion t J) α C := by
  intro A B h hs
  exact hs.weaken fun _ _ he ↦ he.trans (portion_mono t h)

/-- The first ordinal decrease and width can be chosen independently
of the subunion. After each threshold we obtain a fixed set of labels,
a finite exceptional cover, and winning strategies on a new reservoir. -/
theorem first_move (hp : PointFinite t) (ha : α < ω₁)
    (hl : L.Infinite) (hc : C.Nonempty)
    (h : ∀ J ⊆ L, J.Infinite → Spoil s (· ⊆ portion t J) α C) :
    ∃ γ < α, ∃ m : ℕ, ∀ N : ℕ, ∃ F : Finset ℕ, F.card ≤ m ∧ (∀ n ∈ F, N ≤ n) ∧
      ∃ E : Set ℕ, E.Finite ∧ ∃ M : Set ℕ, M.Infinite ∧
        ∀ J ⊆ M, J.Infinite → Spoil s (· ⊆ portion t J) γ (cut s C F \ portion t E) := by
  obtain ⟨z, hz⟩ := hc
  let P (a : Iio α × ℕ) (J : Set ℕ) :=
    ∀ N : ℕ, ∃ F : Finset ℕ, F.card ≤ a.2 ∧ (∀ n ∈ F, N ≤ n) ∧
      Spoil s (· ⊆ portion t J) a.1.val (cut s C F)
  have hm (a) : Monotone (P a) := by
    intro A B ha hh N
    obtain ⟨F, hf, he, hs⟩ := hh N
    exact ⟨F, hf, he, spoil_monotone s t _ _ ha hs⟩
  let R := L \ {n | z ∈ t n}
  have step (J : Set ℕ) (hj : J ⊆ R) (hJ : J.Infinite) : ∃ a, P a J := by
    have hs := h J (hj.trans sdiff_subset) hJ
    rw [Spoil] at hs
    rcases hs with hs | ⟨γ, m, hh⟩
    · obtain ⟨n, hn, hm'⟩ := mem_iUnion₂.mp (hs hz)
      exact ((hj hn).2 hm').elim
    exact ⟨(γ, m), hh⟩
  have : Countable (Iio α) := (countable_Iio_of_lt_omega_one ha).to_subtype
  obtain ⟨⟨γ, m⟩, A, -, ha', K, -, hK, hh⟩ := fix_witness (hl.sdiff (hp z)) P hm step
  refine ⟨γ.val, γ.property, m, fun N ↦ ?_⟩
  let Q (F : Finset ℕ) (J : Set ℕ) := F.card ≤ m ∧ (∀ n ∈ F, N ≤ n) ∧
    Spoil s (· ⊆ portion t (A ∪ J)) γ.val (cut s C F)
  have hq (F) : Monotone (Q F) := by
    intro B B' hb h
    exact ⟨h.1, h.2.1, spoil_monotone s t _ _ (union_subset_union Subset.rfl hb) h.2.2⟩
  obtain ⟨F, B, -, hB, M, -, hM, hu⟩ := fix_witness hK Q hq
    fun J hj hJ ↦ hh J hj hJ N
  have hf := hu M Subset.rfl hM
  refine ⟨F, hf.1, hf.2.1, A ∪ B, ha'.union hB, M, hM, ?_⟩
  intro J hj hJ
  have ht := (hu J hj hJ).2.2
  rw [← union_assoc, portion_union] at ht
  rw [← spoil_sdiff] at ht ⊢
  rwa [Set.sdiff_sdiff]

end TopologyByExample.Alpha.Overlap
