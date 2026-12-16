/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ReciprocalSubsets

/-!
# The alternating reciprocal subset

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology OnePoint
namespace TopologyByExample.AlternatingReciprocals
open ReciprocalSubsets

/-- The exact range of the alternating sequence in Example 32, item 3. -/
def subset : Set ℝ := reciprocalSet ∪ range (fun n ↦ 1 + reciprocal n)

/-- The lower reciprocal tail, which omits the point one. -/
def tail (n : ℕ) : ℝ := reciprocal (n + 1)

/-- The upper convergent sequence, including its limit one. -/
def translated (p : OnePoint ℕ) : ℝ := 1 + (FortSpaces.harmonicMap p).val

/-- The lower tail is an embedded discrete sequence. -/
theorem isEmbedding_tail : IsEmbedding tail :=
  isEmbedding_reciprocal.comp
    (IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_of_discreteTopology
      Nat.succ_injective (fun _ _ ↦ isOpen_discrete _)).isEmbedding

/-- The upper sequence has exactly the convergent-sequence topology. -/
theorem isEmbedding_translated : IsEmbedding translated :=
  (Homeomorph.addLeft (1 : ℝ)).isEmbedding.comp
    (IsEmbedding.subtypeVal.comp harmonicHomeomorph.isEmbedding)

/-- Reassigning the shared point one gives the disjoint lower and upper pieces. -/
theorem subset_eq : subset = range tail ∪ range translated := by
  ext x
  constructor
  · rintro (⟨n, rfl⟩ | ⟨n, rfl⟩)
    · cases n with
      | zero => exact Or.inr ⟨∞, by norm_num [translated, FortSpaces.harmonicMap, reciprocal]⟩
      | succ n => exact Or.inl ⟨n, rfl⟩
    · exact Or.inr ⟨n, rfl⟩
  · rintro (⟨n, rfl⟩ | ⟨p, rfl⟩)
    · exact Or.inl ⟨n + 1, rfl⟩
    · cases p with
      | infty => exact Or.inl ⟨0, by norm_num [translated, FortSpaces.harmonicMap, reciprocal]⟩
      | coe n => exact Or.inr ⟨n, rfl⟩

/-- Every lower point is at most one half. -/
theorem tail_le_half (n : ℕ) : tail n ≤ 1 / 2 := by
  unfold tail reciprocal
  rw [div_le_iff₀ (by positivity)]
  have h : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  push_cast
  linarith

/-- Every upper point is at least one. -/
theorem one_le_translated (p : OnePoint ℕ) : 1 ≤ translated p := by
  cases p with
  | infty => simp [translated, FortSpaces.harmonicMap]
  | coe n =>
    change 1 ≤ 1 + 1 / ((n : ℝ) + 1)
    exact le_add_of_nonneg_right (by positivity)

/-- The alternating reciprocal subset is a discrete sequence plus a convergent sequence. -/
def homeomorph : subset ≃ₜ ℕ ⊕ OnePoint ℕ :=
  (Homeomorph.setCongr subset_eq).trans
    ((SeparatedRealSubsets.cutHomeomorph (range tail) (range translated) (3 / 4)
      (by
        rintro _ ⟨n, rfl⟩
        change tail n < (3 : ℝ) / 4
        have h := tail_le_half n
        linarith)
      (by
        rintro _ ⟨p, rfl⟩
        change (3 : ℝ) / 4 < translated p
        have h := one_le_translated p
        linarith)).trans
      (isEmbedding_tail.toHomeomorph.symm.sumCongr isEmbedding_translated.toHomeomorph.symm))

end TopologyByExample.AlternatingReciprocals
