/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeEmbedding.Semilinear
public import Mathlib.Order.Sigma

/-!
# Families of countable order trees

Put countably many trees in a single ambient tree by taking their disjoint
sum. The comparison theorem for its subsets applies to these components.
An arbitrary array only uses countably many members of the given family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.TreeEmbedding

open BetterQuasiOrder

variable {I : Type*} {T : I → Type} [∀ i, PartialOrder (T i)]

/-- The disjoint sum of semilinear orders is semilinear. -/
theorem Semilinear.sigma {J : Type} {U : J → Type} [∀ i, PartialOrder (U i)]
    (h : ∀ i, Semilinear (U i)) : Semilinear (Sigma U) := by
  rintro _ _ _ ⟨i, a, b, hab⟩ ⟨_, c, _, hcb⟩
  exact (h i hab hcb).imp Sigma.mk_le_mk_iff.mpr Sigma.mk_le_mk_iff.mpr

private theorem countable_family {S : ℕ → Type} [∀ i, PartialOrder (S i)]
    [∀ i, Countable (S i)] (h : ∀ i, Semilinear (S i)) :
    IsBQO (fun i j ↦ Nonempty (S i ↪o S j)) := by
  let F (i : ℕ) := range (Sigma.mk i : S i → Sigma S)
  refine Good.of_map (Semilinear.sigma h).isBQO F (fun _ _ _ ↦ mem_univ _) ?_
  rintro i j ⟨e, he, hm⟩
  choose u hu using fun x : S i ↦ he (show Sigma.mk i x ∈ F i from mem_range_self x)
  refine ⟨OrderEmbedding.ofMapLEIff u fun x y ↦ ?_⟩
  have hx := hm _ (mem_range_self x) _ (mem_range_self y)
  rw [← hu, ← hu, Sigma.mk_le_mk_iff, Sigma.mk_le_mk_iff] at hx
  exact hx.symm

/-- Testing every sequence of values suffices for the array property. -/
theorem bqo_of_sequences {r : I → I → Prop}
    (h : ∀ g : ℕ → I, IsBQO (fun i j ↦ r (g i) (g j))) : IsBQO r := by
  intro A f hf _
  have : Countable (range f) := hf.countable
  have : Nonempty (range f) := ⟨⟨f A, mem_range_self A⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (range f)
  let g (n) := (e n).val
  have hcan (x : I) (hx : x ∈ range f) : ∃ n, g n = x := by
    obtain ⟨n, hn⟩ := he ⟨x, hx⟩
    exact ⟨n, congrArg Subtype.val hn⟩
  choose! k hk using hcan
  obtain ⟨X, hx, hu⟩ := h g A _ (hf.map k) fun _ _ ↦ mem_univ _
  rw [hk _ (mem_range_self X), hk _ (mem_range_self (shift X))] at hu
  exact ⟨X, hx, hu⟩

/-- Countable semilinear orders are better quasi ordered under embeddings
which preserve and reflect the order. -/
theorem Semilinear.family [∀ i, Countable (T i)] (h : ∀ i, Semilinear (T i)) :
    IsBQO (fun i j ↦ Nonempty (T i ↪o T j)) :=
  bqo_of_sequences fun g ↦ countable_family (S := fun n ↦ T (g n)) fun n ↦ h (g n)

/-- Any sequence of countable semilinear orders contains an order embedding
from an earlier member into a later one. -/
theorem Semilinear.sequence (S : ℕ → Type) [∀ i, PartialOrder (S i)]
    [∀ i, Countable (S i)] (h : ∀ i, Semilinear (S i)) :
    ∃ i j, i < j ∧ Nonempty (S i ↪o S j) :=
  (Semilinear.family h).wellQuasiOrdered id

end TopologyByExample.TreeEmbedding
