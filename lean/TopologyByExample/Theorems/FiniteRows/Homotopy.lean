/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Relative contractions for finite row complements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open Cardinal

universe u v w

variable {X : Type u} [TopologicalSpace X] {I : Type v} {p : X → I}

namespace Rows

/-- Every subset of finitely many products of time singletons and rows
is closed, even if the row pieces are arbitrary. -/
private theorem closed_slices (h : Rows p) {D : Set (unitInterval × X)}
    (hf : ((fun z ↦ (z.1, rangeFactorization p z.2)) '' D).Finite) : IsClosed D := by
  let L := fun z : unitInterval × X ↦ (z.1, rangeFactorization p z.2)
  let A := fun i : unitInterval × range p ↦ {x | (i.1, x) ∈ D ∧ p x = i.2.val}
  have he : D = ⋃ i ∈ L '' D, {i.1} ×ˢ A i := by
    ext z
    constructor
    · exact fun hz ↦ mem_iUnion₂.mpr ⟨_, mem_image_of_mem L hz, rfl, hz, rfl⟩
    · intro hz
      obtain ⟨i, -, ht, hx, -⟩ := mem_iUnion₂.mp hz
      rwa [← show z.1 = i.1 from ht] at hx
  rw [he]
  refine hf.isClosed_biUnion fun i _ ↦ isClosed_singleton.prod (h.closed ?_)
  refine (finite_singleton i.2.val).subset ?_
  rintro _ ⟨x, hx, rfl⟩
  exact hx.2

/-- Every self-map is homotopic to the identity relative to any set it
fixes if the labels can also encode a real parameter. This works even
when the fixed set is not closed. -/
theorem relative (h : Rows p) (hs : #(unitInterval × range p) ≤ #(range p))
    (r : ContinuousMap X X) {S : Set X} (hr : EqOn r id S) :
    (ContinuousMap.id X).HomotopicRel r S := by
  classical
  obtain ⟨e⟩ := hs
  choose a ha using (fun i : range p ↦ i.property : ∀ i : range p, ∃ x, p x = i.val)
  let L := fun z : unitInterval × X ↦ (z.1, rangeFactorization p z.2)
  let H (z : unitInterval × X) :=
    if z.2 ∈ S then z.2 else if z.1 = 0 then z.2 else
      if z.1 = 1 then r z.2 else a (e (L z))
  have hc : Continuous H := by
    apply continuous_iff_isClosed.mpr
    intro C hC
    rcases (h.closed_iff _).mp hC with rfl | hf
    · simp
    let D := {z : unitInterval × X | z.2 ∉ S ∧ z.1 ≠ 0 ∧ z.1 ≠ 1 ∧ a (e (L z)) ∈ C}
    have hd : IsClosed D := by
      apply h.closed_slices
      refine (hf.preimage (Subtype.val_injective.comp e.injective).injOn).subset ?_
      rintro _ ⟨z, hz, rfl⟩
      exact ⟨_, hz.2.2.2, ha _⟩
    have he : H ⁻¹' C = (univ ×ˢ (S ∩ C)) ∪ ({0} ×ˢ C) ∪ ({1} ×ˢ (r ⁻¹' C)) ∪ D := by
      ext ⟨t, x⟩
      by_cases hx : x ∈ S
      · simp [H, D, hx, show r x = x from hr hx]
        tauto
      by_cases h₀ : t = 0
      · simp [H, D, hx, h₀]
      by_cases h₁ : t = 1 <;> simp [H, D, hx, h₀, h₁]
    rw [he]
    have ht := h.closed (hf.subset (image_mono (inter_subset_right (s := S))))
    exact (((isClosed_univ.prod ht).union (isClosed_singleton.prod hC)).union
      (isClosed_singleton.prod (hC.preimage r.continuous))).union hd
  refine ⟨⟨⟨⟨H, hc⟩, ?_, ?_⟩, ?_⟩⟩
  · intro x
    change H (0, x) = x
    simp [H]
  · intro x
    change H (1, x) = r x
    by_cases hx : x ∈ S
    · exact (show H (1, x) = x from ite_eq_left hx).trans (hr hx).symm
    simp [H, hx]
  · exact fun _ _ hx ↦ ite_eq_left hx

/-- Under the same size hypothesis one can contract to any point while
fixing it at every stage. -/
theorem pointed (h : Rows p) (hs : #(unitInterval × range p) ≤ #(range p)) (x : X) :
    (ContinuousMap.id X).HomotopicRel (ContinuousMap.const X x) {x} := by
  apply h.relative hs
  rintro _ rfl
  rfl

end Rows

end TopologyByExample.FiniteRows
