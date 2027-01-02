/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Chain
import all TopologyByExample.Theorems.AlphaTimingTests.Dual

/-!
# Uniform tests for increasing unions

On each positive set take an infinite test at each index. The tail
on which a member of the ideal passes all tests must be independent
of the positive set. For a maximal ideal one sequence suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

open Timing.Ultra Filter

variable {B : Set (Set ℕ)}

/-- One sequence of infinite tests on each positive set, with uniform
eventual avoidance. -/
def TailTests (B : Set (Set ℕ)) : Prop :=
  ∃ Z : BoundingIndex → ↥(Bᶜ) → Set ℕ, (∀ i X, Z i X ⊆ X.val ∧ (Z i X).Infinite) ∧
    ∀ E ∈ B, ∃ j, ∀ i ≥ j, ∀ X, (Z i X ∩ E).Finite

/-- Uniform tests describe increasing unions of bipolar families in ZFC. -/
theorem tail_iff : TailTests B ↔ ChainUnion B := by
  constructor
  · rintro ⟨Z, hz, he⟩
    let T (i : BoundingIndex) := ⋃ j ≥ i, range (Z j)
    refine ⟨fun i ↦ orth (T i), ?_, fun _ ↦ bipolar_orth _, Subset.antisymm ?_ ?_⟩
    · intro i j hij E hm W hw
      obtain ⟨k, hk, h⟩ := mem_iUnion₂.mp hw
      exact hm W (mem_iUnion₂.mpr ⟨k, hij.trans hk, h⟩)
    · intro E h
      obtain ⟨j, hj⟩ := he E h
      apply mem_iUnion.mpr
      refine ⟨j, fun W hw ↦ ?_⟩
      obtain ⟨i, hi, X, rfl⟩ := mem_iUnion₂.mp hw
      rw [inter_comm]
      exact hj i hi X
    intro E h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    by_contra hn
    let X : ↥(Bᶜ) := ⟨E, hn⟩
    have hfin := hj (Z j X) (mem_iUnion₂.mpr ⟨j, le_rfl, mem_range_self X⟩)
    exact (hz j X).2 (hfin.subset fun _ h ↦ ⟨(hz j X).1 h, h⟩)
  rintro ⟨K, hm, hk, hB⟩
  have hex (i : BoundingIndex) (X : ↥(Bᶜ)) :
      ∃ Z ⊆ X.val, Z.Infinite ∧ Z ∈ orth (K i) := by
    have hn : X.val ∉ orth (orth (K i)) := by
      rw [show orth (orth (K i)) = K i from hk i]
      exact fun h ↦ X.property (hB.symm.subset (mem_iUnion.mpr ⟨i, h⟩))
    change ¬ ∀ Z ∈ orth (K i), (X.val ∩ Z).Finite at hn
    push Not at hn
    obtain ⟨Z, hz, hi⟩ := hn
    exact ⟨_, inter_subset_left, hi, fun E he ↦
      (hz E he).subset (inter_subset_inter inter_subset_right Subset.rfl)⟩
  choose Z hs hi ho using hex
  refine ⟨Z, fun i X ↦ ⟨hs i X, hi i X⟩, fun E he ↦ ?_⟩
  rw [hB] at he
  obtain ⟨j, hj⟩ := mem_iUnion.mp he
  exact ⟨j, fun i h X ↦ ho i X _ (hm h hj)⟩

/-- The restriction criterion stated entirely in terms of infinite test sets. -/
theorem tail_iff_bounded (hd : boundingNumber = dominatingNumber) :
    TailTests B ↔ ∃ F, B = bounded F :=
  tail_iff.trans (chain_iff hd)

/-- In the maximal case a single sequence suffices. Its tail refines
each ultrafilter member modulo finite sets. -/
theorem ultra_iff (hd : boundingNumber = dominatingNumber) (p : Ultrafilter ℕ) :
    (∃ F, dual p = bounded F) ↔
      ∃ Z : BoundingIndex → Set ℕ, (∀ i, (Z i).Infinite) ∧
        ∀ A ∈ p, ∃ j, ∀ i ≥ j, (Z i \ A).Finite := by
  rw [← tail_iff_bounded hd]
  constructor
  · rintro ⟨Z, hz, he⟩
    let X : ↥((dual p)ᶜ) := ⟨Set.univ, fun h ↦ h univ_mem⟩
    refine ⟨fun i ↦ Z i X, fun i ↦ (hz i X).2, fun A ha ↦ ?_⟩
    obtain ⟨j, hj⟩ := he Aᶜ (Ultrafilter.compl_notMem_iff.mpr ha)
    exact ⟨j, fun i hi ↦ (hj i hi X).subset fun _ h ↦ ⟨h.1, h.2⟩⟩
  rintro ⟨Z, hz, he⟩
  choose b hb using fun X : ↥((dual p)ᶜ) ↦ he X.val (Classical.byContradiction X.property)
  refine ⟨fun i X ↦ Z (max i (b X)) ∩ X.val, fun i X ↦ ⟨inter_subset_right, ?_⟩, ?_⟩
  · have hi := hz (max i (b X))
    have hf := hb X (max i (b X)) (le_max_right _ _)
    apply (hi.sdiff hf).mono
    rintro n ⟨hn, hx⟩
    exact ⟨hn, Classical.byContradiction fun h ↦ hx ⟨hn, h⟩⟩
  intro E he'
  obtain ⟨j, hj⟩ := he Eᶜ (Ultrafilter.compl_mem_iff_notMem.mpr he')
  exact ⟨j, fun i hi X ↦ (hj _ (le_max_of_le_left hi)).subset fun _ h ↦
    ⟨h.1.1, fun hn ↦ hn h.2⟩⟩

end RowGraphs

end TopologyByExample.Alpha
