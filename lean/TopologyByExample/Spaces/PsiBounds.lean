/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiRecognition

/-!
# A smallness hypothesis for λ-sets

When λ-sets have size at most ℵ₁, the same bound holds for every closed
discrete subspace of a separable pseudonormal Fréchet–Urysohn Hausdorff
space. In particular there are no pseudonormal Ψ-like examples of larger size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PsiPartitions

open Cardinal Topology TopologicalSpace CardinalCharacteristics

/-- All λ-sets in the Cantor space have size at most ℵ₁. -/
def SmallLambdaSets : Prop := ∀ T : Set Bits, LambdaSet T → #T ≤ ℵ₁

/-- A single cardinal suffices to test the smallness hypothesis. -/
theorem smallLambdaSets_iff :
    SmallLambdaSets ↔ ¬ ∃ T : Set Bits, LambdaSet T ∧ #T = aleph 2 := by
  constructor
  · rintro h ⟨T, ht, he⟩
    exact (aleph_lt_aleph.mpr one_lt_two).not_ge (he.ge.trans (h T ht))
  intro h T ht
  by_contra! hT
  apply h
  apply ht.exists_of_le
  rw [← one_add_one_eq_two, ← succ_aleph]
  exact Order.succ_le_of_lt hT

/-- Closed discrete subsets are small in the corresponding separable spaces. -/
theorem SmallLambdaSets.closedDiscrete (h : SmallLambdaSets) {X : Type}
    [TopologicalSpace X] [T2Space X] [FrechetUrysohnSpace X] [SeparableSpace X]
    [PseudonormalSpace X] {E : Set X} (hc : IsClosed E) (hd : IsDiscrete E) :
    #E ≤ ℵ₁ := by
  obtain ⟨T, ht, he⟩ := exists_lambdaSet hc hd
  exact he.ge.trans (h T ht)

/-- The same bound holds for the whole cardinal spectrum of Ψ-like spaces. -/
theorem SmallLambdaSets.bound (h : SmallLambdaSets) {κ : Cardinal.{0}} (hr : Realizes κ) :
    κ ≤ ℵ₁ := by
  by_contra! hκ
  obtain ⟨T, ht, he⟩ := (realizes_iff (aleph0_lt_aleph_one.trans hκ)).mp hr
  exact hκ.not_ge (he.ge.trans (h T ht))

/-- A joint hypothesis on λ-sets and the dominating number. -/
def SmallLambdaLargeD : Prop := SmallLambdaSets ∧ ℵ₁ < dominatingNumber

/-- There is no example of size 𝔡 when λ-sets are small and 𝔡 is large. -/
theorem SmallLambdaLargeD.not_realizes (h : SmallLambdaLargeD) :
    ¬Realizes dominatingNumber := fun hr ↦ h.2.not_ge (h.1.bound hr)

/-- In this situation the bounding number is ℵ₁. -/
theorem SmallLambdaLargeD.bounding (h : SmallLambdaLargeD) :
    boundingNumber = ℵ₁ := (h.1.bound realizes_boundingNumber).antisymm aleph_one_le_boundingNumber

/-- The λ-set hypothesis is exactly a restriction on the extent of
separable pseudonormal Fréchet–Urysohn Hausdorff spaces. -/
theorem smallLambdaSets_iff_closedDiscrete :
    SmallLambdaSets ↔ ∀ (X : Type) [TopologicalSpace X] [T2Space X]
      [FrechetUrysohnSpace X] [SeparableSpace X] [PseudonormalSpace X],
      ∀ E : Set X, IsClosed E → IsDiscrete E → #E ≤ ℵ₁ := by
  refine ⟨fun h _ _ _ _ _ _ _ hc hd ↦ h.closedDiscrete hc hd, ?_⟩
  intro h T ht
  obtain ⟨X, _, E, _, _, _, _, hc, hd, he⟩ := (closedDiscrete_iff #T).mpr ⟨T, ht, rfl⟩
  exact he.trans (h X E hc hd)

end TopologyByExample.PsiPartitions
