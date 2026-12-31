/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanTrace.Slices
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Nat.Pairing

/-!
# Hereditary Rothberger selection by reducing the tuple length

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanTrace

variable {X : Type} [TopologicalSpace X]

/-- For a sequence of nonempty open families, a single choice in each
row can cover the points belonging to all the row unions. -/
def Single (X : Type) [TopologicalSpace X] : Prop :=
  ∀ {I : ℕ → Type} [∀ k, Nonempty (I k)] (U : ∀ k, I k → Set X),
    (∀ k i, IsOpen (U k i)) →
    ∃ f : ∀ k, I k, ∀ x, (∀ k, ∃ i, x ∈ U k i) → ∃ k, x ∈ U k (f k)

/-- In a finite power one may first leave exceptional tuples uncovered. -/
def SingleAway (X : Type) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∀ {I : ℕ → Type} [∀ k, Nonempty (I k)] (U : ∀ k, I k → Set (Fin n → X)),
    (∀ k i, IsOpen (U k i)) →
    ∃ f : ∀ k, I k, Away fun t ↦ (∀ k, ∃ i, t ∈ U k i) → ∃ k, t ∈ U k (f k)

private def gather {I : ℕ → Type} (f : ∀ i k, I (Nat.pair i k)) (n : ℕ) : I n :=
  cast (congrArg I (Nat.pair_unpair n)) (f n.unpair.1 n.unpair.2)

private theorem gather_pair {I : ℕ → Type} (f : ∀ i k, I (Nat.pair i k)) (i k : ℕ) :
    gather f (Nat.pair i k) = f i k := by
  unfold gather
  exact eq_of_heq ((cast_heq _ _).trans (by rw [Nat.unpair_pair]))

/-- Separate blocks of rows handle each slice and each diagonal. -/
theorem single_power (h : ∀ n, SingleAway X n) (n : ℕ) : Single (Fin n → X) := by
  classical
  induction n with
  | zero =>
    intro I hi U ho
    obtain ⟨f, hf⟩ := h 0 U ho
    exact ⟨f, hf.zero⟩
  | succ n ih =>
    intro I hi U ho
    obtain ⟨f, hf⟩ := h (n + 1) (fun k ↦ U (Nat.pair 0 k)) (fun _ ↦ ho _)
    obtain ⟨C, hc, he⟩ := hf.slices
    have : Countable C := hc.to_subtype
    obtain ⟨e, hs⟩ := exists_surjective_nat (Option (Slice n C))
    have aux (j : ℕ) :
        ∃ g : ∀ k, I (Nat.pair (j + 1) k), ∀ b, e j = some b → ∀ z : Fin n → X,
          (∀ k, ∃ i, sliceMap b z ∈ U k i) →
          ∃ k, sliceMap b z ∈ U (Nat.pair (j + 1) k) (g k) := by
      cases he' : e j with
      | none => exact ⟨fun _ ↦ Classical.arbitrary _, fun _ hb ↦ by cases hb⟩
      | some b =>
        obtain ⟨g, hg⟩ := ih
          (fun k i ↦ sliceMap b ⁻¹' U (Nat.pair (j + 1) k) i)
          (fun _ _ ↦ (ho _ _).preimage (continuous_sliceMap b))
        exact ⟨g, fun b' hb z hz ↦ by
          cases hb
          exact hg z (fun _ ↦ hz _)⟩
    choose g hg using aux
    let a : ∀ j k, I (Nat.pair j k) := fun j ↦ Nat.casesOn j f g
    refine ⟨gather a, fun t ht ↦ ?_⟩
    rcases he t with htop | ⟨b, z, rfl⟩
    · obtain ⟨k, hk⟩ := htop (fun _ ↦ ht _)
      exact ⟨Nat.pair 0 k, by rw [gather_pair]; exact hk⟩
    obtain ⟨j, hj⟩ := hs (some b)
    obtain ⟨k, hk⟩ := hg j b hj z ht
    exact ⟨Nat.pair (j + 1) k, by rw [gather_pair]; exact hk⟩

/-- A single selection covering all the common points of the families
gives the same principle in every subspace. -/
theorem Single.of_isInducing (h : Single X) {Y : Type} [TopologicalSpace Y] {e : Y → X}
    (he : IsInducing e) : Single Y := by
  classical
  intro I hi U ho
  choose V hv hvu using fun k i ↦ he.isOpen_iff.mp (ho k i)
  obtain ⟨f, hf⟩ := h V hv
  refine ⟨f, fun y hy ↦ ?_⟩
  simp only [← hvu, mem_preimage] at hy ⊢
  exact hf _ hy

open CoverGames

/-- Restricting the principle to actual covers gives Rothberger selection. -/
theorem Single.rothberger (h : Single X) : Wins .point .one .sequence X := by
  classical
  have aux (U : ℕ → Set (Set X)) (hu : ∀ k, Legal .point (U k)) :
      ∃ f : ℕ → Set X, (∀ k, f k ∈ U k) ∧ ∀ x, ∃ k, x ∈ f k := by
    have : ∀ k, Nonempty (U k) := fun k ↦ (hu k).1.to_subtype
    obtain ⟨f, hf⟩ := h (fun k (i : U k) ↦ i.val) (fun k i ↦ (hu k).2.1 _ i.property)
    refine ⟨fun k ↦ f k, fun k ↦ (f k).property, fun x ↦ hf x fun k ↦ ?_⟩
    obtain ⟨V, hv, hx⟩ := (hu k).2.2.2 {x} ⟨x, rfl⟩
    exact ⟨⟨V, hv⟩, hx rfl⟩
  choose! f hf hs using aux
  refine ⟨fun U n ↦ {f U n}, fun U V n h ↦ ?_, fun U hu ↦ ⟨fun n ↦ ?_, ?_⟩⟩
  · rw [show U = V from funext fun i ↦ h i trivial]
  · exact ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := hs U hu x
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

end TopologyByExample.BooleanTrace
