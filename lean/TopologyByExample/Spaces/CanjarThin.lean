/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TowerUltrafilterPoints
import Mathlib.Order.Interval.Finset.Basic

/-!
# Choosing a fast tower

At each stage decide a set and thin the side retained so that its
increasing enumeration exceeds the prescribed function.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Canjar

open Cardinal TowerUltrafilter

private theorem thin {B : Set ℕ} (hB : B.Infinite) (g : ℕ → ℕ) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ range f ⊆ B ∧ ∀ n, g n < f n := by
  choose t ht hgt using hB.exists_gt
  let f : ℕ → ℕ := Nat.rec (t (g 0)) fun n k ↦ t (max k (g (n + 1)))
  refine ⟨f, strictMono_nat_of_lt_succ fun n ↦ ?_, range_subset_iff.mpr ?_, ?_⟩
  · exact (le_max_left _ _).trans_lt (hgt _)
  · rintro (_ | _)
    · exact ht _
    · exact ht _
  · rintro (_ | _)
    · exact hgt _
    · exact (le_max_right _ _).trans_lt (hgt _)

private theorem step {B : Set ℕ} (hB : B.Infinite) (D : Set ℕ) (g : ℕ → ℕ) :
    ∃ A ⊆ B, A.Infinite ∧ (B \ A).Infinite ∧ (A ⊆ D ∨ A ⊆ Dᶜ) ∧
      ∃ f : ℕ → ℕ, StrictMono f ∧ range f = A ∧ ∀ n, g n < f n := by
  have hd : ∃ E ⊆ B, E.Infinite ∧ (E ⊆ D ∨ E ⊆ Dᶜ) := by
    by_cases h : (B ∩ D).Infinite
    · exact ⟨_, inter_subset_left, h, Or.inl inter_subset_right⟩
    · exact ⟨B \ D, sdiff_subset,
        Set.Infinite.mono (s := B \ (B ∩ D))
          (fun _ hx ↦ ⟨hx.1, fun hd ↦ hx.2 ⟨hx.1, hd⟩⟩) (hB.sdiff (not_infinite.mp h)),
        Or.inr fun _ hx ↦ hx.2⟩
  obtain ⟨E, hEB, hE, he⟩ := hd
  obtain ⟨F, hFE, hF, hgap⟩ := exists_split hE
  obtain ⟨f, hf, hs, hg⟩ := thin hF g
  refine ⟨range f, (hs.trans hFE).trans hEB, infinite_range_of_injective hf.injective,
    Set.Infinite.mono (s := E \ F) (fun _ hx ↦ ⟨hEB hx.1, fun hy ↦ hx.2 (hs hy)⟩) hgap,
    he.imp (hs.trans hFE |>.trans) (hs.trans hFE |>.trans), f, hf, rfl, hg⟩

/-- The tower can decide one set and meet one lower bound at every stage. -/
theorem fast_tower (D : Idx → Set ℕ) (g : Idx → ℕ → ℕ) :
    ∃ A : Idx → Set ℕ, (∀ i, (A i).Infinite) ∧
      (∀ i j, i < j → A j ⊆* A i ∧ (A i \ A j).Infinite) ∧
      (∀ i, A i ⊆ D i ∨ A i ⊆ (D i)ᶜ) ∧
      ∀ i, ∃ f : ℕ → ℕ, StrictMono f ∧ range f = A i ∧ ∀ n, g i n < f n := by
  choose! f hs hi hd he hb using
    fun (i : Idx) (B : Set ℕ) (h : B.Infinite) ↦ step h (D i) (g i)
  obtain ⟨A, hA, hde, hf⟩ := exists_almostDecreasing f
    fun i B h ↦ ⟨hs i B h, hi i B h, hd i B h⟩
  refine ⟨A, hA, hde, fun i ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨B, h, -, heq⟩ := hf i
    rw [heq]
    exact he i B h
  · obtain ⟨B, h, -, heq⟩ := hf i
    rw [heq]
    exact hb i B h

end TopologyByExample.Canjar
