/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Representation
import TopologyByExample.Theorems.TinyBundle047

/-!
# Increasing unions of Fréchet ideals on a scale

When the bounding and dominating numbers are equal the restriction
form is equivalent to being the union of an increasing chain of
bipolar ideals indexed by the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

open Filter

variable {B : Set (Set ℕ)}

/-- A chain of bipolar ideals of length 𝔟. Repetitions are allowed. -/
def ChainUnion (B : Set (Set ℕ)) : Prop :=
  ∃ K : BoundingIndex → Set (Set ℕ), Monotone K ∧ (∀ i, Bipolar (K i)) ∧ B = ⋃ i, K i

/-- The family of domains on which g is already a bound for F. -/
def atBound (F : Set (ℕ → ℕ)) (g : ℕ → ℕ) : Set (Set ℕ) :=
  {E | ∀ f ∈ F, {n ∈ E | g n < f n}.Finite}

theorem atBound_bipolar (F : Set (ℕ → ℕ)) (g : ℕ → ℕ) : Bipolar (atBound F g) := by
  have he : atBound F g = orth ((fun f : ℕ → ℕ ↦ {n | g n < f n}) '' F) := by
    ext E
    constructor
    · rintro h _ ⟨f, hf, rfl⟩
      exact h f hf
    exact fun h f hf ↦ h _ (mem_image_of_mem _ hf)
  rw [he]
  apply bipolar_orth

theorem atBound_mono (F : Set (ℕ → ℕ)) {g h : ℕ → ℕ} (hg : g ≤ᶠ[atTop] h) :
    atBound F g ⊆ atBound F h := by
  intro E he f hf
  obtain ⟨N, hN⟩ := eventually_atTop.mp hg
  refine ((finite_Iio N).union (he f hf)).subset ?_
  rintro n ⟨hn, ht⟩
  rcases lt_or_ge n N with h | h
  · exact .inl h
  exact .inr ⟨hn, lt_of_le_of_lt (hN n h) ht⟩

theorem chain_of_bounded (hd : boundingNumber = dominatingNumber) (F : Set (ℕ → ℕ)) :
    ChainUnion (bounded F) := by
  obtain ⟨d, -, hinc, hdom⟩ := exists_increasing_dominating_scale hd
  refine ⟨fun i ↦ atBound F (d i), ?_, fun _ ↦ atBound_bipolar _ _, Subset.antisymm ?_ ?_⟩
  · intro i j hij
    rcases hij.eq_or_lt with h | h
    · rw [h]
    exact atBound_mono F ((hinc _ _ h).mono fun _ h ↦ h.le)
  · rintro E ⟨g, hg⟩
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hdom g
    exact mem_iUnion.mpr ⟨i, atBound_mono F hi hg⟩
  intro E he
  obtain ⟨i, hi⟩ := mem_iUnion.mp he
  exact ⟨d i, hi⟩

/-- Assign the bound at the first appearance of a set (or at any later
appearance). A higher test sees only violations in its own ideal. -/
theorem ChainUnion.assigned (hd : boundingNumber = dominatingNumber) (hb : ChainUnion B) :
    Assigned B := by
  obtain ⟨d, -, hinc, hdom⟩ := exists_increasing_dominating_scale hd
  obtain ⟨K, hm, hk, rfl⟩ := hb
  choose a ha using fun E : (⋃ i, K i) ↦ mem_iUnion.mp E.property
  refine ⟨fun E ↦ d (a E), fun f ↦ ?_⟩
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hdom f
  have hsub (E : (⋃ j, K j)) : {n ∈ E.val | d (a E) n < f n} ∈ K i := by
    rcases le_or_gt (a E) i with h | h
    · have he := hm h (ha E)
      rw [← show orth (orth (K i)) = K i from hk i] at he ⊢
      exact fun Z hz ↦ (he Z hz).subset (inter_subset_inter (sep_subset _ _) Subset.rfl)
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      (hi.trans ((hinc _ _ h).mono fun _ h ↦ h.le))
    apply (hk i).finite_mem
    exact (finite_Iio N).subset fun n hn ↦ lt_of_not_ge fun h ↦ hn.2.not_ge (hN n h)
  intro X hx
  apply mem_iUnion.mpr
  refine ⟨i, ?_⟩
  rw [← show orth (orth (K i)) = K i from hk i]
  intro Z hz
  apply hx Z
  rintro _ ⟨E, rfl⟩
  exact hz _ (hsub E)

/-- Characterisation by increasing unions under 𝔟 = 𝔡. -/
theorem chain_iff (hd : boundingNumber = dominatingNumber) :
    ChainUnion B ↔ ∃ F, B = bounded F := by
  refine ⟨fun h ↦ assigned_iff.mp (h.assigned hd), ?_⟩
  rintro ⟨F, rfl⟩
  exact chain_of_bounded hd F

end RowGraphs

end TopologyByExample.Alpha
