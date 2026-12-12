/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A homeomorphism orbit in a single quasi-component

If every orbit of a compact space crosses a clopen cut, a finite sequence of clopen
swaps produces a fixed-point-free homeomorphism. Thus the homeomorphism fixed-point
property forces one orbit to stay in one quasi-component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem remove_fixed_points (f g : X ≃ₜ X) (B : Set X)
    (hf : IsClopen {x | f x = x}) (hB : IsClopen B) (hg : ∀ x ∈ B, g x ∉ B) :
    ∃ k : X ≃ₜ X, IsClopen {x | k x = x} ∧ ∀ x, k x = x → f x = x ∧ x ∉ B := by
  classical
  let A := B ∩ {x | f x = x}
  have hA : IsClopen A := hB.inter hf
  have hd : ∀ x ∈ A, g x ∉ A := fun x hx h ↦ hg x hx.1 h.1
  let k := (clopenSwap g A hA hd).trans f
  have heq : {x | k x = x} = {x | f x = x} ∩ (A ∪ g.symm ⁻¹' A)ᶜ := by
    ext x
    change f (clopenSwap g A hA hd x) = x ↔ f x = x ∧ ¬(x ∈ A ∨ g.symm x ∈ A)
    by_cases hx : x ∈ A
    · rw [clopenSwap_apply_of_mem g A hA hd hx]
      have hne : f (g x) ≠ x := fun h ↦ hd x hx ((f.injective (h.trans hx.2.symm)).symm ▸ hx)
      simp [hne, hx]
    by_cases hy : g.symm x ∈ A
    · have hswap : clopenSwap g A hA hd x = g.symm x := by simp [clopenSwap, hx, hy]
      have hne : g.symm x ≠ x := fun h ↦ hx (h ▸ hy)
      rw [hswap, show f (g.symm x) = g.symm x from hy.2]
      simp [hy, hne]
    rw [clopenSwap_apply_of_not_mem g A hA hd hx hy]
    simp [hx, hy]
  refine ⟨k, heq.symm ▸ hf.inter (hA.union (hA.preimage g.symm.continuous)).compl, ?_⟩
  intro x hx
  have h : x ∈ {x | k x = x} := hx
  rw [heq] at h
  exact ⟨h.1, fun hb ↦ h.2 (Or.inl ⟨hb, h.1⟩)⟩

variable [CompactSpace X] [HomeomorphismFixedPointProperty X]

/-- Some orbit of a compact space with the homeomorphism fixed-point property stays in
the quasi-component of its starting point. -/
theorem exists_orbit_in_quasiComponent (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [HomeomorphismFixedPointProperty X] :
    ∃ x : X, ∀ U : Set X, IsClopen U → x ∈ U → ∀ g : X ≃ₜ X, g x ∈ U := by
  classical
  by_contra! h
  have hcover : ∀ x : X, ∃ B : Set X, IsClopen B ∧ x ∈ B ∧
      ∃ g : X ≃ₜ X, ∀ y ∈ B, g y ∉ B := by
    intro x
    obtain ⟨U, hU, hx, g, hg⟩ := h x
    exact ⟨U ∩ g ⁻¹' Uᶜ, hU.inter (hU.compl.preimage g.continuous), ⟨hx, hg⟩,
      g, fun _ hy hgy ↦ hy.2 hgy.1⟩
  choose B hB hx g hg using hcover
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover B (fun x ↦ (hB x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have aux (t : Finset X) : ∃ f : X ≃ₜ X, IsClopen {x | f x = x} ∧
      ∀ x, f x = x → ∀ i ∈ t, x ∉ B i := by
    induction t using Finset.induction_on with
    | empty => exact ⟨Homeomorph.refl X, by simp [isClopen_univ], by simp⟩
    | @insert i t _ ih =>
      obtain ⟨f, hf, ht⟩ := ih
      obtain ⟨k, hk, hsub⟩ := remove_fixed_points f (g i) (B i) hf (hB i) (hg i)
      refine ⟨k, hk, fun x hfix j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (hsub x hfix).2
      · exact ht x (hsub x hfix).1 j hj
  obtain ⟨f, _, hf⟩ := aux s
  obtain ⟨x, hfix⟩ := HomeomorphismFixedPointProperty.out f
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact hf x hfix i hi hxi

/-- Every compact homogeneous space with the homeomorphism fixed-point property is
connected. -/
theorem preconnectedSpace_of_compact_homogeneous_homeomorphismFixedPointProperty
    [HomogeneousSpace X] : PreconnectedSpace X := by
  obtain ⟨x, hx⟩ := exists_orbit_in_quasiComponent X
  refine preconnectedSpace_iff_clopen.mpr fun U hU ↦ ?_
  by_cases h : x ∈ U
  · right
    apply eq_univ_of_forall
    intro y
    obtain ⟨g, rfl⟩ := HomogeneousSpace.out x y
    exact hx U hU h g
  · left
    apply eq_empty_of_forall_notMem
    intro y
    obtain ⟨g, rfl⟩ := HomogeneousSpace.out x y
    exact hx Uᶜ hU.compl h g

end TopologyByExample.HomeoGroups
