/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionCompact

/-!
# Sparse repetitions

Spread a repeating sequence over a thin set of indices. We can bound how
many entries differ from a prescribed value on each of countably many
finite sets of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open Function

variable {X : Type*} [TopologicalSpace X]

/-- Placing a repeating sequence at any infinite list of distinct indices suffices. -/
theorem repeats_extend (x : Space X) {f : ℕ → ℕ} (hf : Injective f) (y : ℕ → X) :
    Repeats (extend f x.val y) := by
  intro q
  apply ((x.property q).image hf.injOn).mono
  rintro _ ⟨n, hn, rfl⟩
  change orbit (extend f x.val y (f n)) = q
  rw [hf.extend_apply]
  exact hn

/-- A diagonal injection avoiding the first n+1 finite sets at step n. -/
theorem avoiding {S : ℕ → Set ℕ} (hs : ∀ n, (S n).Finite) :
    ∃ f : ℕ → ℕ, Injective f ∧ ∀ i n, i ≤ n → f n ∉ S i := by
  have h (n : ℕ) : ∃ m, Nat.pair n m ∉ ⋃ i ∈ Iic n, S i := by
    have hi : Injective (Nat.pair n) := fun _ _ he ↦ (Nat.pair_eq_pair.mp he).2
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := ((infinite_range_of_injective hi).sdiff
      ((finite_Iic n).biUnion fun i _ ↦ hs i)).nonempty
    exact ⟨m, hm⟩
  choose m hm using h
  refine ⟨fun n ↦ Nat.pair n (m n), fun _ _ he ↦ (Nat.pair_eq_pair.mp he).1, ?_⟩
  exact fun i n hi hn ↦ hm n (mem_iUnion₂.mpr ⟨i, hi, hn⟩)

/-- In a nonhomogeneous factor every repeating sequence differs infinitely
often from each constant sequence. -/
theorem infinite_diff (h : ¬ HomogeneousSpace X) (x : Space X) (a : X) :
    {i | x.val i ≠ a}.Infinite :=
  fun hf ↦ h (homogeneous_of_tail x.property hf fun _ hi ↦ not_not.mp hi)

/-- On any prescribed nth finite set, at most n entries of the resulting
sequence differ from a. -/
theorem sparse [Nonempty (Space X)] (a : X) {S : ℕ → Set ℕ} (hs : ∀ n, (S n).Finite) :
    ∃ y : Space X, ∀ n (F : Finset ℕ), ↑F ⊆ S n → (∀ i ∈ F, y.val i ≠ a) → F.card ≤ n := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  obtain ⟨f, hf, ha⟩ := avoiding hs
  refine ⟨⟨_, repeats_extend x hf (fun _ ↦ a)⟩, fun n F hF hy ↦ ?_⟩
  have hsub : F ⊆ (Finset.range n).image f := by
    intro i hi
    by_cases he : ∃ k, f k = i
    · obtain ⟨k, rfl⟩ := he
      exact Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr
        (lt_of_not_ge fun hn ↦ ha n k hn (hF hi)), rfl⟩
    exact (hy i hi (extend_apply' x.val (fun _ ↦ a) i he)).elim
  exact (Finset.card_le_card hsub).trans
    (Finset.card_image_le.trans (Finset.card_range _).le)

end TopologyByExample.OrbitRepetition
