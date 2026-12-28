/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplittingCompacta.Supports
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# The splitting principle and the splitting number

The principle `SupportedSplitting` implies that the splitting number is `ℵ₁`. Every infinite set of
natural numbers is a set of first differences of countable data. The reals of the principle whose
indices avoid the supports of these data split it, so any `ℵ₁` of the reals are a splitting family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.SplittingCompacta

open OrdinalCombinatorics CardinalCharacteristics

local notation "Ω" => OrdinalCombinatorics.OmegaOne

/-- Every infinite set of natural numbers is split by the reals of the principle whose indices lie
outside some countable set. -/
private theorem exists_countable_splitsSet {I : Type} {r : I → Set ℕ}
    {N : Set I → Set (Ω × Ω) → Prop}
    (hN : ∀ E : Set (Ω × Ω), E.Countable → ∃ A : Set I, A.Countable ∧ N A E)
    (hr : ∀ A B C X L Y, N A X → N B L → N C Y → ∀ i, i ∉ A → i ∉ B → i ∉ C → ∀ j γ δ,
      (firstDiffs X L Y j γ δ).Infinite → SplitsSet (r i) (firstDiffs X L Y j γ δ))
    {z : Set ℕ} (hz : z.Infinite) : ∃ A : Set I, A.Countable ∧ ∀ i ∉ A, SplitsSet (r i) z := by
  obtain ⟨δ, hδ⟩ := exists_forall_lt (countable_range num)
  let L : Set (Ω × Ω) := (fun n ↦ (num n, num n)) '' z
  have hL : ∀ a b, (a, b) ∈ L ↔ ∃ n ∈ z, num n = a ∧ num n = b := by
    simp [L]
  have he : firstDiffs ∅ L L δ δ δ = z := by
    ext n
    simp only [firstDiffs, mem_ofPred_eq, hL, mem_empty_iff_false, false_iff, not_not]
    constructor
    · rintro ⟨d, -, ⟨m, hm, -, hmn⟩, -⟩
      exact num_injective hmn ▸ hm
    · intro hn
      refine ⟨num n, hδ _ ⟨n, rfl⟩, ⟨n, hn, rfl, rfl⟩, num n, hδ _ ⟨n, rfl⟩, ⟨n, hn, rfl, rfl⟩, ?_⟩
      rintro b hb ⟨m, -, hm, rfl⟩
      exact hb.ne hm
  obtain ⟨A, hA, hAN⟩ := hN ∅ countable_empty
  obtain ⟨B, hB, hBN⟩ := hN L (z.to_countable.image _)
  refine ⟨A ∪ B, hA.union hB, fun i hi ↦ ?_⟩
  have := hr A B B ∅ L L hAN hBN hBN i (fun h ↦ hi (.inl h)) (fun h ↦ hi (.inr h))
    (fun h ↦ hi (.inr h)) δ δ δ
  rw [he] at this
  exact this hz

/-- The principle `SupportedSplitting` implies `𝔰 = ℵ₁`. -/
theorem SupportedSplitting.splittingNumber_eq (h : SupportedSplitting) :
    splittingNumber = ℵ₁ := by
  obtain ⟨I, r, N, ⟨f, hf⟩, hN, hr, -⟩ := h
  refine le_antisymm ?_ aleph_one_le_splittingNumber
  have hI : ℵ₁ ≤ #I := aleph_one_le_continuum.trans (by simpa using mk_le_of_injective hf)
  obtain ⟨T, hT⟩ := le_mk_iff_exists_set.mp hI
  refine (IsSplitting.splittingNumber_le (𝒮 := r '' T) fun z hz ↦ ?_).trans
    (mk_image_le.trans hT.le)
  obtain ⟨A, hA, hs⟩ := exists_countable_splitsSet hN hr hz
  obtain ⟨i, hiT, hiA⟩ : ∃ i ∈ T, i ∉ A := by
    by_contra! hc
    have := (le_aleph0_iff_set_countable.mpr (hA.mono hc))
    exact aleph0_lt_aleph_one.not_ge (hT ▸ this)
  exact ⟨r i, mem_image_of_mem r hiT, hs i hiA⟩

end TopologyByExample.SplittingCompacta
