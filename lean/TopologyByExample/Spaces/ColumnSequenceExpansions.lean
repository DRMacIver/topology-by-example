/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Disjoint open expansions on separated parts

A countable discrete subspace has pairwise disjoint open expansions in
any zero-dimensional ambient space. Expansions on separated sets combine.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences

open Set Topology TopologicalSpace

variable {X : Type*} [TopologicalSpace X] {E F : Set X}

/-- An open expansion with pairwise disjoint members. Only the values on
the indicated set matter. -/
def Expands (E : Set X) : Prop :=
  ∃ U : X → Set X, (∀ x ∈ E, IsOpen (U x) ∧ x ∈ U x) ∧
    ∀ x ∈ E, ∀ y ∈ E, x ≠ y → Disjoint (U x) (U y)

theorem Expands.mono (h : Expands E) (hs : F ⊆ E) : Expands F := by
  obtain ⟨U, hu, hd⟩ := h
  exact ⟨U, fun _ hx ↦ hu _ (hs hx), fun _ hx _ hy ↦ hd _ (hs hx) _ (hs hy)⟩

/-- Restrict the separate expansions to disjoint open neighbourhoods. -/
theorem Expands.union (he : Expands E) (hf : Expands F) (hs : SeparatedNhds E F) :
    Expands (E ∪ F) := by
  classical
  obtain ⟨U, hu, du⟩ := he
  obtain ⟨V, hv, dv⟩ := hf
  obtain ⟨W, Z, hw, hz, hW, hZ, hd⟩ := hs
  refine ⟨fun x ↦ if x ∈ E then U x ∩ W else V x ∩ Z, ?_, ?_⟩
  · intro x hx
    dsimp only
    split_ifs with h
    · exact ⟨(hu x h).1.inter hw, (hu x h).2, hW h⟩
    have hf := hx.resolve_left h
    exact ⟨(hv x hf).1.inter hz, (hv x hf).2, hZ hf⟩
  intro x hx y hy hxy
  dsimp only
  split_ifs with h k k
  · exact (du x h y k hxy).mono inter_subset_left inter_subset_left
  · exact hd.mono inter_subset_right inter_subset_right
  · exact hd.symm.mono inter_subset_right inter_subset_right
  exact (dv x (hx.resolve_left h) y (hy.resolve_left k) hxy).mono
    inter_subset_left inter_subset_left

/-- A countable discrete subspace in a zero-dimensional space has a
disjoint open expansion, by subtracting finitely many earlier clopens. -/
theorem expands_of_countable [ZeroDimensionalSpace X] (hc : E.Countable) (hd : IsDiscrete E) :
    Expands E := by
  classical
  have h (x : E) : ∃ U : Set X, IsClopen U ∧ x.val ∈ U ∧ ∀ y : E, y.val ∈ U → y = x := by
    obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x.val x.property
    have hx : x.val ∈ V := (show x.val ∈ V ∩ E by rw [he]; exact rfl).1
    obtain ⟨U, ⟨hu, hu'⟩, hs⟩ := (nhds_basis_isClopen x.val).mem_iff.mp (hv.mem_nhds hx)
    refine ⟨U, hu, hu', fun y hy ↦ Subtype.ext ?_⟩
    have hy' : y.val ∈ V ∩ E := ⟨hs hy, y.property⟩
    rwa [he, mem_singleton_iff] at hy'
  choose U hu hU hi using h
  have := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat E
  let V (x : E) := U x \ ⋃ y ∈ e ⁻¹' Iio (e x), U y
  have hv (x : E) : IsOpen (V x) ∧ x.val ∈ V x := by
    refine ⟨(hu x).isOpen.sdiff (((finite_Iio (e x)).preimage he.injOn).isClosed_biUnion
      (fun y _ ↦ (hu y).isClosed)), hU x, ?_⟩
    intro hx
    obtain ⟨y, hy, hu'⟩ := mem_iUnion₂.mp hx
    exact (show e y < e x from hy).ne (congrArg e (hi y x hu').symm)
  have hd' (x y : E) (hlt : e x < e y) : Disjoint (V x) (V y) :=
    disjoint_left.mpr fun _ hx hy ↦ hy.2 (mem_iUnion₂.mpr ⟨x, hlt, hx.1⟩)
  refine ⟨fun x ↦ if h : x ∈ E then V ⟨x, h⟩ else ∅, ?_, ?_⟩
  · intro x hx
    simp only [dite_eq_left hx]
    exact hv _
  intro x hx y hy hxy
  simp only [dite_eq_left hx, dite_eq_left hy]
  have hn : e ⟨x, hx⟩ ≠ e ⟨y, hy⟩ := he.ne fun h ↦ hxy (congrArg Subtype.val h)
  exact hn.lt_or_gt.elim (hd' _ _) (fun h ↦ (hd' _ _ h).symm)

end TopologyByExample.ColumnSequences
