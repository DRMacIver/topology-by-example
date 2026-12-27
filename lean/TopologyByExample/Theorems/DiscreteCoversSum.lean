/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.WeaklySigmaDiscrete
import Mathlib.Tactic.TypeStar

/-!
# Topological sums of spaces with discrete covers

Open summands allow one to match corresponding layers of discrete
covers and closedness can be tested separately in each summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Sum Topology TopologicalSpace

namespace TopologyByExample
variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def layer (A : Set X) (B : Set Y) : Set (X ⊕ Y) :=
  {z | Sum.elim (· ∈ A) (· ∈ B) z}

private theorem discrete_layer {A : Set X} {B : Set Y} (ha : IsDiscrete A)
    (hb : IsDiscrete B) : IsDiscrete (layer A B) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro (x | y) h
  · obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp ha x h
    refine ⟨layer U ∅, isOpen_sum_iff.mpr ⟨hu, isOpen_empty⟩, ?_⟩
    ext (z | z)
    · exact (Set.ext_iff.mp he z).trans (by simp)
    simp [layer]
  obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hb y h
  refine ⟨layer ∅ V, isOpen_sum_iff.mpr ⟨isOpen_empty, hv⟩, ?_⟩
  ext (z | z)
  · simp [layer]
  exact (Set.ext_iff.mp he z).trans (by simp)

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem cover_layers {A : ℕ → Set X} {B : ℕ → Set Y}
    (ha : (⋃ n, A n) = univ) (hb : (⋃ n, B n) = univ) :
    (⋃ n, layer (A n) (B n)) = univ := by
  refine eq_univ_of_forall ?_
  rintro (x | y)
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (ha.symm.subset (mem_univ x))
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hb.symm.subset (mem_univ y))
  exact mem_iUnion.mpr ⟨n, hn⟩

/-- A binary sum is σ-discrete exactly when both summands are. -/
theorem SigmaDiscreteSpace.sum_iff :
    SigmaDiscreteSpace (X ⊕ Y) ↔ SigmaDiscreteSpace X ∧ SigmaDiscreteSpace Y := by
  refine ⟨fun h ↦ ⟨of_injective (Y := X ⊕ Y) continuous_inl inl_injective,
    of_injective (Y := X ⊕ Y) continuous_inr inr_injective⟩, ?_⟩
  rintro ⟨h, k⟩
  obtain ⟨A, ha, hd⟩ := h.out
  obtain ⟨B, hb, he⟩ := k.out
  exact ⟨_, cover_layers ha hb, fun i ↦ discrete_layer (hd i) (he i)⟩

/-- A binary sum is σ-closed-discrete exactly when both summands are. -/
theorem SigmaClosedDiscreteSpace.sum_iff :
    SigmaClosedDiscreteSpace (X ⊕ Y) ↔ SigmaClosedDiscreteSpace X ∧ SigmaClosedDiscreteSpace Y := by
  refine ⟨fun h ↦ ⟨of_injective (Y := X ⊕ Y) continuous_inl inl_injective,
    of_injective (Y := X ⊕ Y) continuous_inr inr_injective⟩, ?_⟩
  rintro ⟨h, k⟩
  obtain ⟨A, ha, hd⟩ := h.out
  obtain ⟨B, hb, he⟩ := k.out
  exact ⟨_, cover_layers ha hb, fun i ↦ ⟨isClosed_sum_iff.mpr ⟨(hd i).1, (he i).1⟩,
    discrete_layer (hd i).2 (he i).2⟩⟩

/-- A binary sum is weakly σ-discrete exactly when both summands are. -/
theorem WeaklySigmaDiscreteSpace.sum_iff :
    WeaklySigmaDiscreteSpace (X ⊕ Y) ↔ WeaklySigmaDiscreteSpace X ∧ WeaklySigmaDiscreteSpace Y := by
  refine ⟨fun h ↦ ⟨of_injective (Y := X ⊕ Y) continuous_inl inl_injective,
    of_injective (Y := X ⊕ Y) continuous_inr inr_injective⟩, ?_⟩
  rintro ⟨h, k⟩
  obtain ⟨A, hd, hc, ha⟩ := h.out
  obtain ⟨B, he, hg, hb⟩ := k.out
  refine ⟨_, fun i ↦ discrete_layer (hd i) (he i), fun i ↦
    isClosed_sum_iff.mpr ?_, cover_layers ha hb⟩
  simp only [preimage_iUnion]
  exact ⟨hc i, hg i⟩

end TopologyByExample
