/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTracePatterns
public import Mathlib.Data.Set.Finite.Powerset
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Listing the finite tests

Countably many coordinates give only countably many patterns
on finite tests. List witnessing points with infinite repetition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Function

variable {X I : Type} {S : Set I}

theorem exhaust (hc : S.Countable) :
    ∃ F : ℕ → Set I, Monotone F ∧ (∀ k, F k ⊆ S ∧ (F k).Finite) ∧
      ∀ i ∈ S, ∃ k, i ∈ F k := by
  obtain ⟨j, hj⟩ := Set.countable_iff_exists_injective.mp hc
  let F (k : ℕ) := Subtype.val '' (j ⁻¹' Iio k)
  refine ⟨F, fun k l h ↦ image_mono (preimage_mono (Iio_subset_Iio h)), fun k ↦ ?_, ?_⟩
  · exact ⟨image_subset_iff.mpr fun i _ ↦ i.property, ((finite_Iio k).preimage hj.injOn).image _⟩
  intro i hi
  exact ⟨j ⟨i, hi⟩ + 1, ⟨i, hi⟩, Nat.lt_succ_self _, rfl⟩

theorem witnesses [Nonempty X] (B : I → Set X) (hc : S.Countable) :
    ∃ w : ℕ → X, ∀ T ⊆ S, T.Finite → ∀ (x : X) (m : ℕ),
      ∃ n ≥ m, ∀ i ∈ T, w n ∈ B i ↔ x ∈ B i := by
  let R (T : Set I) (x : X) := {i ∈ T | x ∈ B i}
  let D := ⋃ T ∈ {T | T.Finite ∧ T ⊆ S}, invFun (R T) '' 𝒫 T
  have hd : D.Countable := (countable_ofPred_finite_subset hc).biUnion fun T ht ↦
    (ht.1.powerset.image _).countable
  obtain ⟨v, hv⟩ := (hd.insert (Classical.arbitrary X)).exists_eq_range
    (insert_nonempty _ _)
  refine ⟨fun n ↦ v (Nat.unpair n).1, fun T hs ht x m ↦ ?_⟩
  have hp : invFun (R T) (R T x) ∈ D := mem_iUnion₂.mpr
    ⟨T, ⟨ht, hs⟩, R T x, fun _ hi ↦ hi.1, rfl⟩
  obtain ⟨k, hk⟩ := (show invFun (R T) (R T x) ∈ range v by
    rw [← hv]; exact mem_insert_of_mem _ hp)
  refine ⟨Nat.pair k m, Nat.right_le_pair _ _, fun i hi ↦ ?_⟩
  simp only [Nat.unpair_pair]
  rw [hk]
  have he := invFun_eq (f := R T) (show ∃ y, R T y = R T x from ⟨x, rfl⟩)
  have ha : i ∈ R T (invFun (R T) (R T x)) ↔ i ∈ R T x := by rw [he]
  simpa [R, hi] using ha

end TopologyByExample.MooreTraces
