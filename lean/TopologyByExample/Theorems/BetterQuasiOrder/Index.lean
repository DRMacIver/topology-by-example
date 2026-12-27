/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Ellentuck.Ramsey

/-!
# Infinite sets and the shift for better quasi orders

Arrays are indexed by infinite subsets of the natural numbers. The order used
here is inclusion and the shift removes the least element. Ellentuck's theorem
supplies the homogeneous subcone for each Borel test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BetterQuasiOrder

open Ellentuck

/-- The inclusion order on the infinite index sets. -/
scoped instance indexOrder : PartialOrder Ellentuck :=
  PartialOrder.lift val val_injective

/-- Inclusion is the order on indices. -/
theorem le_iff {A B : Ellentuck} : A ≤ B ↔ val A ⊆ val B := Iff.rfl

/-- Every index belongs to the cone of all infinite sets. -/
def full : Ellentuck := ⟨univ, infinite_univ⟩

/-- The full cone contains each index. -/
theorem le_full (A : Ellentuck) : A ≤ full := subset_univ _

/-- The first member of an infinite set of natural numbers. -/
def first (A : Ellentuck) : ℕ := sInf (val A)

/-- The first member belongs to the index set. -/
theorem first_mem (A : Ellentuck) : first A ∈ val A :=
  Nat.sInf_mem (infinite_val A).nonempty

/-- The first member is least. -/
theorem first_le {A : Ellentuck} {n : ℕ} (h : n ∈ val A) : first A ≤ n := Nat.sInf_le h

/-- The shift deletes the least element. -/
def shift (A : Ellentuck) : Ellentuck :=
  ⟨val A \ {first A}, (infinite_val A).sdiff (finite_singleton _)⟩

/-- A cone is closed under the shift. -/
theorem shift_le (A : Ellentuck) : shift A ≤ A := sdiff_subset

/-- The shift strictly increases the first element. -/
theorem first_lt (A : Ellentuck) : first A < first (shift A) := by
  have h := first_mem (shift A)
  exact lt_of_le_of_ne (first_le h.1) (Ne.symm h.2)

/-- An index with a prescribed first element stays so after thinning if the
element is retained. -/
theorem first_eq {A B : Ellentuck} (h : B ≤ A) (h' : first A ∈ val B) :
    first B = first A :=
  le_antisymm (first_le h') (first_le (le_iff.mp h (first_mem B)))

/-- The index of the first element is continuous in the Ellentuck topology. -/
theorem continuous_first : Continuous first := by
  rw [continuous_def]
  intro U _ A hA
  refine ⟨{first A}, by simpa using first_mem A, fun B hB ↦ ?_⟩
  change first B ∈ U
  rw [first_eq hB.2 (hB.1 (Finset.mem_singleton_self _))]
  exact hA

/-- The shift is continuous in the Ellentuck topology. -/
theorem continuous_shift : Continuous shift := by
  rw [continuous_def]
  intro U hu A hA
  obtain ⟨s, hs, hsu⟩ := hu (shift A) hA
  refine ⟨insert (first A) s, ?_, fun B hB ↦ hsu ⟨?_, ?_⟩⟩
  · intro i hi
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact first_mem _
    · exact (hs hi).1
  · intro i hi
    have he : first B = first A := first_eq hB.2 (hB.1 (Finset.mem_insert_self _ _))
    exact ⟨hB.1 (Finset.mem_insert_of_mem hi), by rw [he]; exact (hs hi).2⟩
  · intro i hi
    have he : first B = first A := first_eq hB.2 (hB.1 (Finset.mem_insert_self _ _))
    exact ⟨hB.2 hi.1, by rw [← he]; exact hi.2⟩

/-- The cone below any infinite index set is open. -/
theorem isOpen_cone (A : Ellentuck) : IsOpen {B | B ≤ A} := by
  intro B hB
  exact ⟨∅, by simp, fun C hC ↦ hC.2.trans hB⟩

/-- The Borel sets we use as tests on the index space. -/
scoped instance indexMeasurable : MeasurableSpace Ellentuck := borel Ellentuck

/-- The index space carries its Borel measurable structure. -/
scoped instance indexBorel : BorelSpace Ellentuck := ⟨rfl⟩

/-- An Ellentuck Borel family can be made constant on all infinite subsets of
some smaller index set. -/
theorem homogeneous (A : Ellentuck) {S : Set Ellentuck} (hS : MeasurableSet S) :
    ∃ B ≤ A, (∀ C ≤ B, C ∈ S) ∨ ∀ C ≤ B, C ∉ S := by
  obtain ⟨M, hm, hi, h⟩ := completelyRamsey_of_baireMeasurableSet hS.baireMeasurableSet
    ∅ (val A) (infinite_val A)
  have hh (X : Ellentuck) (hx : X ≤ (⟨M, hi⟩ : Ellentuck)) : X ∈ interval ∅ M :=
    ⟨by simp, (le_iff.mp hx).trans subset_union_right⟩
  exact ⟨⟨M, hi⟩, hm, h.imp (fun hy X hx ↦ hy (hh X hx))
    (fun hn X hx ↦ disjoint_left.mp hn (hh X hx))⟩

end TopologyByExample.BetterQuasiOrder
