/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ

/-!
# TBE-OP-5696: the sum of a point and the Sierpiński space has the fixed-point property
for homeomorphisms

We prove that every autohomeomorphism of the sum of a point and the Sierpiński space (`Unit ⊕ Prop`)
has a fixed point: the isolated point `inl ()` is the only point whose singleton is both open and
closed, since in the Sierpiński space the only open set containing `False` is the whole space, so
no singleton of `Prop` is clopen. Hence every homeomorphism fixes `inl ()`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5696

open TopologyByExample TopologyByExample.OpenProblems
open Set


/-- No singleton of the Sierpiński space is both open and has open complement. -/
private theorem not_clopen_singleton (p : Prop) :
    ¬ (IsOpen ({p} : Set Prop) ∧ IsOpen ({p}ᶜ : Set Prop)) := by
  rintro ⟨h1, h2⟩
  have key : ∀ U : Set Prop, IsOpen U → False ∈ U → U = univ := fun U hU hF ↦ by
    have := hU.mem_nhds hF
    rwa [nhds_false, Filter.mem_top] at this
  by_cases hF : False ∈ ({p} : Set Prop)
  · have hT : True ∈ ({p} : Set Prop) := (key _ h1 hF).symm ▸ mem_univ _
    have hTF : True = False := (mem_singleton_iff.1 hT).trans (mem_singleton_iff.1 hF).symm
    exact hTF ▸ trivial
  · have := (key _ h2 hF).symm ▸ mem_univ p
    exact this rfl

/-- TBE-OP-5696 holds: every autohomeomorphism of `Unit ⊕ Prop` fixes the isolated point. -/
theorem proved :
    FrontierMined.PartialMatchPointPlusSierpinskiHasHomeomorphismFixedPointProperty := by
  refine ⟨fun h ↦ ⟨Sum.inl (), ?_⟩⟩
  rcases hx : h (Sum.inl ()) with u | p
  · cases u; rfl
  · exfalso
    apply not_clopen_singleton p
    have e1 : ({p} : Set Prop) = Sum.inr ⁻¹' (h.symm ⁻¹' range Sum.inl) := by
      ext q
      simp only [mem_singleton_iff, mem_preimage, mem_range]
      constructor
      · rintro rfl
        exact ⟨(), by rw [← hx, Homeomorph.symm_apply_apply]⟩
      · rintro ⟨u, hu⟩
        cases u
        have : Sum.inr q = h (Sum.inl ()) := by rw [hu, Homeomorph.apply_symm_apply]
        rw [hx] at this
        exact Sum.inr_injective this
    have e2 : ({p}ᶜ : Set Prop) = Sum.inr ⁻¹' (h.symm ⁻¹' range Sum.inr) := by
      ext q
      simp only [mem_compl_iff, mem_singleton_iff, mem_preimage, mem_range]
      constructor
      · intro hq
        rcases hy : h.symm (Sum.inr q) with u | r
        · exfalso
          cases u
          apply hq
          have : Sum.inr q = h (Sum.inl ()) := by rw [← hy, Homeomorph.apply_symm_apply]
          rw [hx] at this
          exact Sum.inr_injective this
        · exact ⟨r, rfl⟩
      · rintro ⟨r, hr⟩ rfl
        have : h.symm (Sum.inr q) = Sum.inl () := by rw [← hx, Homeomorph.symm_apply_apply]
        rw [this] at hr
        exact Sum.inr_ne_inl hr
    rw [e2, e1]
    exact ⟨(isOpen_range_inl.preimage h.symm.continuous).preimage continuous_inr,
      (isOpen_range_inr.preimage h.symm.continuous).preimage continuous_inr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5696
