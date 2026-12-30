/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanTrace.Slices
public import TopologyByExample.Theorems.HurewiczSelection

/-!
# Hereditary Hurewicz selection by reducing the tuple length

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanTrace

variable {X : Type} [TopologicalSpace X]

/-- For a sequence of open families one can select finitely many
members of each row, eventually covering every point in all row unions. -/
def EventuallyFinite (X : Type) [TopologicalSpace X] : Prop :=
  ∀ {I : ℕ → Type} (U : ∀ k, I k → Set X), (∀ k i, IsOpen (U k i)) →
    ∃ F : ∀ k, Finset (I k), ∀ x, (∀ k, ∃ i, x ∈ U k i) →
      ∀ᶠ k in atTop, ∃ i ∈ F k, x ∈ U k i

/-- The same selection conclusion off the exceptional tuples. -/
def EventuallyFiniteAway (X : Type) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∀ {I : ℕ → Type} (U : ∀ k, I k → Set (Fin n → X)), (∀ k i, IsOpen (U k i)) →
    ∃ F : ∀ k, Finset (I k), Away fun t ↦ (∀ k, ∃ i, t ∈ U k i) →
      ∀ᶠ k in atTop, ∃ i ∈ F k, t ∈ U k i

/-- At stage k use the selections on the first k exceptional slices
and diagonals as well as the selection for unrestricted tuples. -/
theorem eventuallyFinite_power (h : ∀ n, EventuallyFiniteAway X n) (n : ℕ) :
    EventuallyFinite (Fin n → X) := by
  classical
  induction n with
  | zero =>
    intro I U ho
    obtain ⟨F, hf⟩ := h 0 U ho
    exact ⟨F, hf.zero⟩
  | succ n ih =>
    intro I U ho
    obtain ⟨F, hf⟩ := h (n + 1) U ho
    obtain ⟨C, hc, he⟩ := hf.slices
    have : Countable C := hc.to_subtype
    obtain ⟨e, hs⟩ := exists_surjective_nat (Option (Slice n C))
    choose G hg using fun b : Slice n C ↦ ih (fun k i ↦ sliceMap b ⁻¹' U k i)
      (fun _ _ ↦ (ho _ _).preimage (continuous_sliceMap b))
    let V (k j : ℕ) := Option.elim (e j) (F k) fun b ↦ G b k
    refine ⟨fun k ↦ F k ∪ (Finset.range k).biUnion (V k), fun t ht ↦ ?_⟩
    rcases he t with htop | ⟨b, z, rfl⟩
    · filter_upwards [htop ht] with k ⟨i, hi, hm⟩
      exact ⟨i, Finset.mem_union_left _ hi, hm⟩
    obtain ⟨j, hj⟩ := hs (some b)
    filter_upwards [hg b z ht, eventually_gt_atTop j] with k ⟨i, hi, hm⟩ hk
    refine ⟨i, Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨j, Finset.mem_range.mpr hk, ?_⟩), hm⟩
    simpa [V, hj] using hi

/-- The common-points version of finite selection passes to subspaces. -/
theorem EventuallyFinite.of_isInducing (h : EventuallyFinite X)
    {Y : Type} [TopologicalSpace Y] {e : Y → X} (he : IsInducing e) : EventuallyFinite Y := by
  classical
  intro I U ho
  choose V hv hvu using fun k i ↦ he.isOpen_iff.mp (ho k i)
  obtain ⟨F, hf⟩ := h V hv
  refine ⟨F, fun y hy ↦ ?_⟩
  simp only [← hvu, mem_preimage] at hy ⊢
  exact hf _ hy

open SelectionPrinciples

/-- On actual covers the selections give the Hurewicz property. -/
theorem EventuallyFinite.hurewicz (h : EventuallyFinite X) : Hurewicz X := by
  refine hurewicz_iff_indexed.mpr fun U ho hc ↦ ?_
  obtain ⟨F, hf⟩ := h U ho
  exact ⟨F, fun x ↦ hf x (fun k ↦ hc k x)⟩

end TopologyByExample.BooleanTrace
