/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SierpinskiContinuum
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Polish residual sets and uncountable fibers

Deleting closed sets except for discrete midpoint sets leaves a G-delta.
Sierpiński's closed-partition theorem shows that disjoint proper closed pieces
cannot cover a nondegenerate continuum except for countably many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.Conj5ThinSeed

variable {X : Type*} [MetricSpace X]

/-- Discrete subsets of metric spaces are G-delta. -/
theorem isGδ_of_isDiscrete {S : Set X} (hS : IsDiscrete S) : IsGδ S := by
  obtain ⟨U, Z, hU, hZ, rfl⟩ := hS.isLocallyClosed
  exact hU.isGδ.inter hZ.isGδ

/-- Removing the nonmidpoint part of countably many closed rows leaves a G-delta. -/
theorem isGδ_residual {ι : Type*} [Countable ι] (D M : ι → Set X)
    (hD : ∀ i, IsClosed (D i)) (hM : ∀ i, IsDiscrete (M i)) :
    IsGδ (⋃ i, D i \ M i)ᶜ := by
  rw [compl_iUnion]
  apply IsGδ.iInter
  intro i
  rw [compl_sdiff]
  exact (isGδ_of_isDiscrete (hM i)).union (hD i).isOpen_compl.isGδ

/-- Thinning a G-delta residual to one port on selected fibers preserves G-delta. -/
theorem isGδ_thinned {Y Ω F : Set X} (hY : IsGδ Y) (hΩ : IsOpen Ω)
    (hF : IsDiscrete F) {C : Type*} [TopologicalSpace C] [T1Space C]
    (p : X → C) (hp : Continuous p) {B : Set C} (hB : B.Countable) :
    IsGδ (F ∪ ((Y ∩ Ω) \ p ⁻¹' B)) := by
  apply (isGδ_of_isDiscrete hF).union
  rw [sdiff_eq]
  apply (hY.inter hΩ.isGδ).inter
  have he : (p ⁻¹' B)ᶜ = ⋂ b ∈ B, (p ⁻¹' {b})ᶜ := by
    ext x
    simp only [mem_compl_iff, mem_preimage, mem_iInter, mem_singleton_iff]
    exact ⟨fun h b hb he ↦ h (he ▸ hb), fun h hb ↦ h (p x) hb rfl⟩
  rw [he]
  exact IsGδ.biInter hB fun b _ ↦ (isClosed_singleton.preimage hp).isOpen_compl.isGδ

variable {ι : Type*} [Countable ι]

/-- A nondegenerate continuum has uncountably many points outside disjoint proper closed pieces. -/
theorem not_countable_residual {C : Set X} (hCc : IsCompact C) (hCp : IsPreconnected C)
    (hCn : ¬C.Subsingleton) (F : ι → Set X) (hF : ∀ i, IsClosed (F i))
    (hdis : Pairwise (Disjoint on F)) (hproper : ∀ i, ¬C ⊆ F i) :
    ¬(C \ ⋃ i, F i).Countable := by
  intro hR
  let R := C \ ⋃ i, F i
  let : Countable R := hR.to_subtype
  let G : ι ⊕ R → Set X := Sum.elim F (fun x ↦ {x.val})
  have hGc (i : ι ⊕ R) : IsClosed (G i) := by
    cases i with
    | inl i => exact hF i
    | inr x => exact isClosed_singleton
  have hGd : Pairwise (Disjoint on G) := by
    intro i j hij
    cases i with
    | inl i =>
      cases j with
      | inl j => exact hdis (fun he ↦ hij (congrArg Sum.inl he))
      | inr y =>
        apply disjoint_left.mpr
        rintro z hz rfl
        exact y.property.2 (mem_iUnion.mpr ⟨i, hz⟩)
    | inr x =>
      cases j with
      | inl j =>
        apply disjoint_left.mpr
        rintro z rfl hz
        exact x.property.2 (mem_iUnion.mpr ⟨j, hz⟩)
      | inr y =>
        apply disjoint_left.mpr
        rintro z rfl hz
        apply hij
        exact congrArg Sum.inr (Subtype.ext hz)
  have hCG : C ⊆ ⋃ i, G i := by
    intro x hx
    by_cases hf : x ∈ ⋃ i, F i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hf
      exact mem_iUnion.mpr ⟨Sum.inl i, hi⟩
    · exact mem_iUnion.mpr ⟨Sum.inr ⟨x, hx, hf⟩, rfl⟩
  have hsingle := hCp.subsingleton_setOf_inter_nonempty hGc hGd hCc hCG
  obtain ⟨x, hx, _, _, _⟩ := not_subsingleton_iff.mp hCn
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hCG hx)
  have hCGi : C ⊆ G i := by
    intro y hy
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hCG hy)
    have he : j = i := hsingle ⟨y, hy, hj⟩ ⟨x, hx, hi⟩
    exact he ▸ hj
  cases i with
  | inl i => exact hproper i hCGi
  | inr x => exact hCn fun y hy z hz ↦ (hCGi hy).trans (hCGi hz).symm

end TopologyByExample.Conj5ThinSeed
