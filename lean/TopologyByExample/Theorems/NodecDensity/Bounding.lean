/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009

/-!
# The bounding number and closure tests on a dense sequence

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

open Cardinal CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] {E : Set X}

/-- Diagonalize finitely many rows of the array of tests using one
eventual bound. Each tail of the chosen open sets is dense, while
every point of the small set misses a tail. -/
theorem avoid (p : ℕ → X) (hd : DenseRange p) (U : ℕ → ℕ → Set X)
    (hu : ∀ i j, IsOpen (U i j) ∧ p i ∈ U i j)
    (he : ∀ x ∈ E, ∀ i, ∃ j, x ∉ U i j)
    (hc : #E < Cardinal.lift.{u} boundingNumber) : IsMeagre E := by
  choose a ha using fun x : E ↦ he x x.property
  let f (x : E) (n : ℕ) := (Finset.range (n + 1)).sup (a x)
  have hs : #(range f) < boundingNumber := by
    rw [← Cardinal.lift_lt.{0, u}]
    exact (mk_range_le_lift (f := f)).trans_lt (by simpa using hc)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hs
  let W (n : ℕ) := ⋃ i ∈ Finset.range (n + 1), ⋂ j ∈ Finset.range (g n + 1), U i j
  have ho (n : ℕ) : IsOpen (W n) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
    isOpen_biInter_finset fun j _ ↦ (hu i j).1
  let V (k : ℕ) := ⋃ n ≥ k, W n
  have dn (k : ℕ) : Dense (V k) := by
    apply Dense.mono _ hd
    rintro _ ⟨i, rfl⟩
    exact mem_iUnion₂.mpr ⟨max i k, le_max_right _ _, mem_iUnion₂.mpr
      ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le (le_max_left _ _)),
        mem_iInter₂.mpr fun _ _ ↦ (hu i _).2⟩⟩
  have hm (k : ℕ) : IsMeagre (V k)ᶜ :=
    (isClosed_compl_and_isNowhereDense_compl.mpr
      ⟨isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ho n, dn k⟩).2.isMeagre
  apply (isMeagre_iUnion hm).mono
  intro x hx
  let y : E := ⟨x, hx⟩
  obtain ⟨k, hk⟩ := eventually_atTop.1 (hg (f y) (mem_range_self y))
  apply mem_iUnion.mpr
  refine ⟨k, fun h ↦ ?_⟩
  obtain ⟨n, hn, ht⟩ := mem_iUnion₂.mp h
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp ht
  have hle : a y i ≤ g n := (Finset.le_sup (f := a y) hi).trans (hk n hn)
  exact ha y i (mem_iInter₂.mp hm _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hle)))

end TopologyByExample.NodecDensity
