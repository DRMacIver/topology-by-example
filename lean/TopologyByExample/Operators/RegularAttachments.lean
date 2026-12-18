/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Operators.TwoPoleTransfers
public import Mathlib.Topology.Instances.Rat

/-!
# Regular open sets after attaching points

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A pole has a proper neighbourhood but every neighbourhood of it is dense. -/
theorem TwoPoleExtension.not_semiregularSpace [Nonempty X] :
    ¬SemiregularSpace (TwoPoleExtension X) := by
  intro h
  obtain ⟨V, hreg, hv, hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show pole false ∈ ({pole true}ᶜ : Set (TwoPoleExtension X)) by simp)
    (isClosed_singleton_pole true).isOpen_compl
  change interior (closure V) = V at hreg
  have ho : IsOpen V := hreg ▸ isOpen_interior
  have hd : Dense V := dense_range_base.mono (range_subset_iff.mpr (ho.2 false hv))
  rw [hd.closure_eq, interior_univ] at hreg
  exact hsub (show pole true ∈ V by rw [← hreg]; trivial) rfl

namespace WedgeAt

/-- Adjoining an isolated point above a nonisolated point preserves semiregularity
of a regular T₁ base. -/
theorem semiregular_sierpinski [RegularSpace X] [T1Space X] (p : X)
    (hp : ¬IsOpen ({p} : Set X)) : SemiregularSpace (WedgeAt X Prop p False) := by
  let W := WedgeAt X Prop p False
  let i : X → W := inl
  let j : Prop → W := inr
  let r : W → X := retractLeft
  have hi : Continuous i := continuous_inl
  have hr : Continuous r := continuous_retractLeft
  have cover (x : W) : x ∈ range i ∨ x ∈ range j := by
    change x ∈ range i ∪ range j
    rw [show range i ∪ range j = univ from range_inl_union_range_inr]
    trivial
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_
  · intro V hV
    change interior (closure V) = V at hV
    exact hV ▸ isOpen_interior
  have lift (a : X) (ha : i a ∈ U) : ∃ V : Set W, interior (closure V) = V ∧
      i a ∈ V ∧ V ⊆ U := by
    obtain ⟨K, hk, hc, hsub⟩ := exists_mem_nhds_isClosed_subset
      ((hU.preimage hi).mem_nhds (show a ∈ i ⁻¹' U from ha))
    refine ⟨_, interior_closure_idem, (isOpen_interior.preimage hr).subset_interior_closure
      (show i a ∈ r ⁻¹' interior K by simpa [i, r] using mem_interior_iff_mem_nhds.mpr hk),
      interior_subset.trans ?_⟩
    refine (closure_minimal (preimage_mono interior_subset) (hc.preimage hr)).trans ?_
    intro y hy
    have hy' := hsub (show r y ∈ K from hy)
    rcases cover y with ⟨b, rfl⟩ | ⟨b, rfl⟩
    · simpa [i, r] using hy'
    have hf : False ∈ j ⁻¹' U := by simpa [r, i, j] using hy'
    have hu := (hU.preimage (show Continuous j from continuous_inr)).mem_nhds hf
    rw [nhds_false, Filter.mem_top] at hu
    change b ∈ j ⁻¹' U
    rw [hu]
    trivial
  rcases cover x with ⟨a, rfl⟩ | ⟨a, rfl⟩
  · exact lift a hx
  by_cases ha : a
  · have he : a = True := propext (iff_true_intro ha)
    subst a
    have ho : IsOpen ({j True} : Set W) := by
      simpa [j] using isOpen_image_inr_of_notMem (x₀ := p) (y₀ := False)
        isOpen_singleton_true (by simp)
    refine ⟨_, interior_closure_idem, ho.subset_interior_closure (mem_singleton _), ?_⟩
    let V := interior (closure ({j True} : Set W))
    have hsub : i ⁻¹' V ⊆ ({p} : Set X) := by
      intro b hb
      have h : i b ∈ r ⁻¹' ({p} : Set X) :=
        closure_minimal (singleton_subset_iff.mpr (by simp [j, r]))
          (isClosed_singleton.preimage hr) (interior_subset hb)
      simpa [i, r] using h
    have he : i ⁻¹' V = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro b hb
      have e : b = p := hsub hb
      exact hp ((subset_antisymm hsub (singleton_subset_iff.mpr (e ▸ hb))) ▸
        (show IsOpen (i ⁻¹' V) from isOpen_interior.preimage hi))
    intro y hy
    have hn (b : X) : i b ∉ V := fun h ↦ (show b ∉ i ⁻¹' V by simp [he]) h
    rcases cover y with ⟨b, rfl⟩ | ⟨b, rfl⟩
    · exact (hn b hy).elim
    by_cases hb : b
    · rwa [propext (iff_true_intro hb)]
    exact (hn p (by simpa [i, j, hb] using hy)).elim
  · have e : j a = i p := by simp [i, j, ha]
    rw [e] at hx ⊢
    exact lift p hx

end WedgeAt

/-- The rational line wedged with the Sierpiński space is semiregular. -/
theorem rationals_sierpinski_semiregular : SemiregularSpace (ClosedPointWedge ℚ Prop) := by
  let : HasClosedPoint ℚ := hasClosedPoint_of_t1Space
  let h : HasClosedPoint Prop := hasClosedPoint_of_compactSpace_t0Space
  apply (Homeomorph.semiregularSpace_iff ClosedPointWedge.equivWedgeAt).mpr
  have he : ClosedPointWedge.canonicalBasepoint h = False := by
    have hc := ClosedPointWedge.isClosed_canonicalBasepoint h
    apply eq_false
    intro ht
    rw [propext (iff_true_intro ht)] at hc
    have hu := hc.isOpen_compl.mem_nhds (show False ∈ ({True}ᶜ : Set Prop) by simp)
    rw [nhds_false, Filter.mem_top] at hu
    exact (show True ∈ ({True}ᶜ : Set Prop) by rw [hu]; trivial) rfl
  rw [he]
  exact WedgeAt.semiregular_sierpinski _ (not_isOpen_singleton _)

end TopologyByExample
