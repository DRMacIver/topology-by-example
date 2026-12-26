/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityComparisons
public import TopologyByExample.Theorems.BasisMultiplicityProducts
public import TopologyByExample.Theorems.BasisMultiplicityDiscrete
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.TypeStar

/-!
# Pointwise and local bases in countable powers

One family of cylinders is used per finite support and assignment of a
basis family to each coordinate in the support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace BasisMultiplicity

variable {I α : Type*} [Finite I] {t : Test} {b : Bound}

/-- Finite products respect each of the multiplicity bounds. -/
theorem Bound.Holds.pi {S : I → Set α} (h : ∀ i, b.Holds (S i)) :
    b.Holds {f : I → α | ∀ i, f i ∈ S i} := by
  cases b with
  | one =>
    exact (show {f : I → α | ∀ i, f i ∈ S i}.Subsingleton from
      fun _ hf _ hg ↦ funext fun i ↦
        (show (S i).Subsingleton from h i) (hf i) (hg i))
  | finite => exact Set.Finite.pi' h
  | countable => exact countable_pi h

variable {X : Type*} [TopologicalSpace X]

/-- Taking all intersections of choices from finitely many families preserves their bound. -/
theorem Limited.intersections {B : I → Set (Set X)} (h : ∀ i, Limited t b (B i)) :
    Limited t b ((fun g : I → Set X ↦ ⋂ i, g i) '' {g | ∀ i, g i ∈ B i}) := by
  intro x
  choose V hv hm using fun i ↦ h i x
  refine ⟨⋂ i, V i, ?_, (Bound.Holds.pi hm).image_subset (fun g ↦ ⋂ i, g i) ?_⟩
  · cases t with
    | point => exact mem_iInter.mpr (show ∀ i, x ∈ V i from hv)
    | neighbourhood => exact Filter.iInter_mem.mpr hv
  rintro _ ⟨⟨g, hg, rfl⟩, y, hy, hy'⟩
  exact ⟨g, fun i ↦ ⟨hg i, y, mem_iInter.mp hy i, mem_iInter.mp hy' i⟩, rfl⟩

/-- A countable power preserves every countable decomposition of a basis into limited families. -/
theorem HasBase.power (h : HasBase ℕ t b X) : HasBase ℕ t b (ℕ → X) := by
  classical
  obtain ⟨B, hb, h⟩ := h
  let J := Σ S : Finset ℕ, S → ℕ
  have : Nonempty J := ⟨⟨∅, fun _ ↦ 0⟩⟩
  obtain ⟨a, ha⟩ := exists_surjective_nat J
  let C (j : J) (i : j.1) := Set.preimage (fun z : ℕ → X ↦ z i.val) '' B (j.2 i)
  let D (j : J) := (fun g : j.1 → Set (ℕ → X) ↦ ⋂ i, g i) '' {g | ∀ i, g i ∈ C j i}
  have hl (j : J) : Limited t b (D j) :=
    Limited.intersections (B := C j) fun i ↦ (h (j.2 i)).preimage (continuous_apply i.val)
  refine HasBase.reindex ⟨D, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, hl⟩ ha
  · intro A hA
    obtain ⟨j, g, hg, rfl⟩ := mem_iUnion.mp hA
    apply isOpen_iInter_of_finite
    intro i
    obtain ⟨U, hu, he⟩ := hg i
    rw [← he]
    exact (hb.isOpen (mem_iUnion.mpr ⟨_, hu⟩)).preimage (continuous_apply i.val)
  intro x A hx ho
  have hn := ho.mem_nhds hx
  rw [nhds_pi, Filter.mem_pi] at hn
  obtain ⟨T, ht, V, hv, hs⟩ := hn
  let S := ht.toFinset
  have hex (i : S) : ∃ (n : ℕ) (U : Set X), U ∈ B n ∧ x i ∈ U ∧ U ⊆ V i.val := by
    obtain ⟨U, hu, hxU, he⟩ := hb.mem_nhds_iff.mp (hv i)
    obtain ⟨n, hm⟩ := mem_iUnion.mp hu
    exact ⟨n, U, hm, hxU, he⟩
  choose n U hu hxU he using hex
  let g := fun i : S ↦ (fun z : ℕ → X ↦ z i.val) ⁻¹' U i
  refine ⟨⋂ i, g i, mem_iUnion.mpr ⟨⟨S, n⟩, g, fun i ↦ mem_image_of_mem _ (hu i), rfl⟩,
    mem_iInter.mpr hxU, fun y hy ↦ hs fun i hi ↦ ?_⟩
  let j : S := ⟨i, ht.mem_toFinset.mpr hi⟩
  exact he j (mem_iInter.mp hy j)

/-- Constant sequences exhibit the factor as a subspace. -/
theorem power_iff :
    HasBase ℕ t b (ℕ → X) ↔ HasBase ℕ t b X := by
  have hi : IsInducing (fun x : X ↦ fun _ : ℕ ↦ x) :=
    .of_comp (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) .id
  exact ⟨HasBase.of_isInducing hi, HasBase.power⟩

end BasisMultiplicity

open BasisMultiplicity

variable {X : Type*} [TopologicalSpace X]

/-- Point-countable bases in countable powers. -/
theorem HasPointCountableBase.power_iff :
    HasPointCountableBase (ℕ → X) ↔ HasPointCountableBase X := by
  simp only [pointCountable_iff_sigma, BasisMultiplicity.power_iff]

/-- σ-disjoint bases in countable powers. -/
theorem HasSigmaDisjointBase.power_iff :
    HasSigmaDisjointBase (ℕ → X) ↔ HasSigmaDisjointBase X := by
  simp only [sigmaDisjoint, BasisMultiplicity.power_iff]

/-- σ-point-finite bases in countable powers. -/
theorem HasSigmaPointFiniteBase.power_iff :
    HasSigmaPointFiniteBase (ℕ → X) ↔ HasSigmaPointFiniteBase X := by
  simp only [sigmaPointFinite, BasisMultiplicity.power_iff]

/-- σ-locally countable bases in countable powers. -/
theorem HasSigmaLocallyCountableBase.power_iff :
    HasSigmaLocallyCountableBase (ℕ → X) ↔ HasSigmaLocallyCountableBase X := by
  simp only [sigmaLocallyCountable, BasisMultiplicity.power_iff]

/-- σ-discrete bases in countable powers. -/
theorem SigmaDiscreteBase.power_iff :
    SigmaDiscreteBase (ℕ → X) ↔ SigmaDiscreteBase X := by
  simp only [sigmaDiscrete, BasisMultiplicity.power_iff]

end TopologyByExample
