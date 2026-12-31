/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteEnds
import all TopologyByExample.Theorems.CoverGames

/-!
# Fan tightness with several added points

The test for finite selections can be restricted to decreasing sequences
of positive traces. For failure of single selections we only need a
sequence of positive traces all of whose transversals are small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteEnds

variable {ι : Type} (I : ι → IdealPoint.System ℕ)


/-- The positive pseudointersection property, in finite selection form. -/
def Diagonal (J : IdealPoint.System ℕ) : Prop :=
  ∀ Q : ℕ → Set ℕ, Antitone Q → (∀ n, ¬J.Small (Q n)) →
    ∃ F : ℕ → Set ℕ, (∀ n, F n ⊆ Q n) ∧ (∀ n, (F n).Finite) ∧ ¬J.Small (⋃ n, F n)

theorem Diagonal.select {J : IdealPoint.System ℕ} (h : Diagonal J)
    (V : ℕ → Set ℕ) (ha : ∀ n, ¬J.Small (V n)) :
    ∃ B : ℕ → Set ℕ, (∀ n, B n ⊆ V n) ∧ (∀ n, (B n).Finite) ∧
      ¬J.Small (⋃ n, B n) := by
  let Q (n : ℕ) := ⋃ i ≥ n, V i
  have hd : Antitone Q := fun _ _ h ↦ iUnion₂_subset fun i hi ↦
    subset_iUnion₂_of_subset i (le_trans h hi) Subset.rfl
  have hp (n) : ¬J.Small (Q n) := fun hs ↦
    ha n (J.mono (subset_iUnion₂_of_subset n (le_refl _) Subset.rfl) hs)
  obtain ⟨F, hf, hg, hh⟩ := h Q hd hp
  refine ⟨fun i ↦ V i ∩ ⋃ n ≤ i, F n, fun _ ↦ inter_subset_left,
    fun i ↦ ((finite_Iic i).biUnion fun n _ ↦ hg n).subset inter_subset_right, fun he ↦ ?_⟩
  apply hh
  apply J.mono _ he
  intro d h
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  obtain ⟨i, hi, hv⟩ := mem_iUnion₂.mp (hf n hn)
  exact mem_iUnion.mpr ⟨i, hv, mem_iUnion₂.mpr ⟨n, hi, hn⟩⟩

/-- Accumulation for sets of isolated points. -/
theorem image_closure {i : ι} {A : Set ℕ} :
    tip I i ∈ closure (point I '' A) ↔ ¬(I i).Small A := by
  rw [adheres I (A := point I '' A) (i := i) (fun ⟨n, _, he⟩ ↦ point_ne_tip I n i he),
    preimage_image_eq _ (point_injective I)]

theorem fan (h : ∀ i, Diagonal (I i)) : FanTightness .fin (Space I) := by
  classical
  constructor
  intro x A hx
  by_cases he : ∃ n, x ∈ A n
  · obtain ⟨n, hn⟩ := he
    refine ⟨fun i ↦ A i ∩ {x}, fun _ ↦ inter_subset_left,
      fun _ ↦ (finite_singleton x).subset inter_subset_right, subset_closure ?_⟩
    exact mem_iUnion.mpr ⟨n, hn, rfl⟩
  cases x with
  | inl n =>
    obtain ⟨_, h', ha⟩ := mem_closure_iff.mp (hx 0) _ (isOpen_point I n) rfl
    rw [mem_singleton_iff] at h'
    rw [h'] at ha
    exact (he ⟨0, ha⟩).elim
  | inr i =>
    obtain ⟨B, hb, hc, hd⟩ := (h i).select (fun n ↦ point I ⁻¹' A n)
      fun n ↦ (adheres I (i := i) (fun ha ↦ he ⟨n, ha⟩)).mp (hx n)
    refine ⟨fun n ↦ point I '' B n, fun n ↦ image_subset_iff.mpr (hb n),
      fun n ↦ (hc n).image _, ?_⟩
    rw [← image_iUnion]
    exact (image_closure I).mpr hd

theorem not_strong (i : ι) (A : ℕ → Set ℕ) (ha : ∀ n, ¬(I i).Small (A n))
    (ht : ∀ u : ℕ → ℕ, (∀ n, u n ∈ A n) → (I i).Small (range u)) :
    ¬FanTightness .one (Space I) := by
  intro hf
  obtain ⟨B, hb, hc, hd⟩ :=
    hf.out (tip I i) (fun n ↦ point I '' A n) fun n ↦ (image_closure I).mpr (ha n)
  have he (n) : ∃ d ∈ A n, B n = {point I d} := by
    obtain ⟨y, hy⟩ := hc n
    obtain ⟨d, h, rfl⟩ := hb n (hy ▸ mem_singleton y : y ∈ B n)
    exact ⟨d, h, hy⟩
  choose u hu he' using he
  apply (image_closure I (i := i)).mp (closure_mono _ hd) (ht u hu)
  intro y hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rw [he'] at hn
  exact ⟨u n, mem_range_self n, (mem_singleton_iff.mp hn).symm⟩

end TopologyByExample.FiniteEnds
