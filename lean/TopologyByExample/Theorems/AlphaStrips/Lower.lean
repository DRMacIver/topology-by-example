/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaStrips.Upper
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Infinitely many missing columns witness failure of the third property

An infinite section through a column contains points above each
possible lower endpoint. Any set with infinitely many infinite
sections therefore meets every sufficiently late strip infinitely.
The untested columns converge and display the obstruction directly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Strips

open CardinalCharacteristics Orthogonal

/-- Given a lower endpoint, choose an element of a section above
that endpoint whenever the section is infinite. -/
theorem next_points (S : Set ℕ) :
    ∃ f : ℕ → ℕ → ℕ, ∀ n k, (column n ∩ S).Infinite →
      k ≤ f n k ∧ Nat.pair n (f n k) ∈ S := by
  have he (n k : ℕ) : ∃ m, (column n ∩ S).Infinite → k ≤ m ∧ Nat.pair n m ∈ S := by
    by_cases h : (column n ∩ S).Infinite
    · obtain ⟨_, ⟨⟨m, rfl⟩, hm⟩, he⟩ :=
        h.exists_notMem_finite ((finite_Iio k).image (Nat.pair n))
      exact ⟨m, fun _ ↦ ⟨le_of_not_gt fun hk ↦ he ⟨m, hk, rfl⟩, hm⟩⟩
    exact ⟨k, fun he ↦ (h he).elim⟩
  choose f hf using he
  exact ⟨f, hf⟩

namespace System

variable (s : System) {C S : Set ℕ} {J : Set BoundingIndex}

/-- The set of columns met infinitely is finite whenever the set
passes a cofinal family of strip tests. -/
theorem finite_sections (hj : boundingNumber ≤ #J) (hs : Avoids (s.strip '' J) S) :
    {n | (column n ∩ S).Infinite}.Finite := by
  obtain ⟨f, hf⟩ := next_points S
  obtain ⟨i, hi⟩ := s.catches f
  have he : ∃ j ∈ J, i ≤ j := by
    by_contra hn
    have h : J ⊆ Iio i := fun j h' ↦ lt_of_not_ge fun hji ↦ hn ⟨j, h', hji⟩
    exact (cardinal_initial_boundingIndex i).not_ge (hj.trans (mk_le_mk_of_subset h))
  obtain ⟨j, hJ, hij⟩ := he
  obtain ⟨k, hk⟩ := eventually_atTop.1 (hi j hij)
  have ht := hs (s.strip j) (mem_image_of_mem _ hJ)
  apply ((finite_Iio k).union (ht.image (fun p ↦ p.unpair.1))).subset
  intro n hn
  rcases lt_or_ge n k with h | h
  · exact .inl h
  obtain ⟨hle, hm⟩ := hf n (s.lower j n) hn
  exact .inr ⟨_, ⟨hm, s.pair_mem.mpr ⟨hle, hk n h⟩⟩, by simp only [Nat.unpair_pair]⟩

/-- Each column whose tip is omitted passes every remaining test. -/
theorem free_column (J : Set BoundingIndex) {n : ℕ} (hn : n ∉ C) :
    Avoids (s.family J C) (column n) := by
  rintro _ (⟨i, -, rfl⟩ | ⟨m, hm, rfl⟩)
  · rw [inter_comm]
    exact s.finite_column i n
  have he : n ≠ m := fun h ↦ hn (h ▸ hm)
  rw [disjoint_iff_inter_eq_empty.mp (disjoint_columns he)]
  exact finite_empty

/-- Infinitely many missing columns and a full-sized collection of
strips force failure of the third property. -/
theorem not_three (hj : boundingNumber ≤ #J) (hc : Cᶜ.Infinite) :
    ¬ @Space .three ℕ (topology (s.family J C)) := by
  intro h
  let e (n : ℕ) := (hc.natEmbedding _ n).val
  have hi : Injective e := Subtype.val_injective.comp (hc.natEmbedding _).injective
  obtain ⟨A, -, -, -, ha, hh⟩ := h.out 0 (column ∘ e)
    (fun n ↦ ⟨to_countable _, infinite_column _,
      (converges_iff _ _).mpr (s.free_column J (hc.natEmbedding _ n).property)⟩) (by nofun)
  have hf := s.finite_sections (S := A) hj fun a he ↦ (converges_iff _ _).mp ha a (.inl he)
  exact hh (hf.preimage hi.injOn)

end System

end TopologyByExample.Alpha.Strips
