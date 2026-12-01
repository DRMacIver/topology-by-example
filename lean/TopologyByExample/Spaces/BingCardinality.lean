/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPositiveCovers
public import TopologyByExample.Spaces.BingSeparation
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Cardinalities and local bases in Bing's examples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter TopologicalSpace Cardinal
open scoped Topology
namespace TopologyByExample.BingExampleG

/-- The full space has the cardinality of the double power set of the reals. -/
theorem cardinality : #Space = 2 ^ ((2 : Cardinal) ^ 𝔠) := by
  let e : Space ≃ Set (Set ℝ) := ⟨Space.support, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  simpa [mk_real] using Cardinal.mk_congr e

/-- Bing's full space exceeds the book's largest cardinality bound. -/
theorem not_cardinality_atMost : ¬ #Space ≤ 2 ^ 𝔠 := by
  rw [cardinality]
  exact (cantor _).not_ge

/-- A finite support, considered as a point of Michael's subspace. -/
def finitePoint (f : Finset Coord) : Michael := ⟨⟨↑f⟩, Or.inr f.finite_toSet⟩

/-- Every point in Michael's space is principal or has a finite support. -/
theorem sum_surjective : Function.Surjective (Sum.elim mPoint finitePoint) := by
  classical
  intro x
  rcases x.property with ⟨r, hr⟩ | hf
  · exact ⟨Sum.inl r, Subtype.ext hr⟩
  · exact ⟨Sum.inr hf.toFinset, Subtype.ext (Space.ext hf.coe_toFinset)⟩

/-- A singleton support determines its unique coordinate. -/
theorem singleton_support_injective : Function.Injective
    (fun q : Coord ↦ finitePoint {q}) := by
  intro q r h
  have h' := congrArg (fun x : Michael ↦ x.val.support) h
  simpa [finitePoint] using h'

/-- Michael's space has cardinality two to the continuum. -/
theorem michael_cardinality : #Michael = 2 ^ 𝔠 := by
  apply le_antisymm
  · have h := mk_le_of_surjective sum_surjective
    have hc : #Coord = 2 ^ 𝔠 := by simp [Coord, mk_real]
    simp only [mk_sum, mk_real, mk_finset_of_infinite, hc, lift_id] at h
    rw [
      add_eq_right (aleph0_le_continuum.trans (cantor 𝔠).le) (cantor 𝔠).le] at h
    exact h
  · simpa [Coord, mk_real] using mk_le_of_injective singleton_support_injective

/-- Michael's space does not have cardinality continuum. -/
theorem michael_not_cardinality_continuum : #Michael ≠ 𝔠 := by
  rw [michael_cardinality]
  exact (cantor 𝔠).ne'

/-- Michael's space satisfies the upper cardinality bound in the charts. -/
theorem michael_cardinality_atMost : #Michael ≤ 2 ^ 𝔠 := michael_cardinality.le

/-- Countably many finite coordinate restrictions cannot form a local basis at a principal point. -/
theorem michael_not_firstCountableTopology : ¬ FirstCountableTopology Michael := by
  classical
  intro h
  let := h
  obtain ⟨U, hU⟩ := (𝓝 (mPoint 0)).exists_antitone_basis
  have hb (n : ℕ) := (nhds_mPoint 0).mem_iff.1 (hU.mem n)
  choose f _ hf using hb
  have hc : (⋃ n, (f n : Set Coord)).Countable :=
    countable_iUnion fun n ↦ (f n).finite_toSet.countable
  obtain ⟨q, hq, hqf⟩ : ∃ q ∈ (point 0).support, q ∉ ⋃ n, (f n : Set Coord) := by
    by_contra hn
    push Not at hn
    exact not_countable_support_point 0 (hc.mono hn)
  have hn : (Subtype.val ⁻¹' yes q : Set Michael) ∈ 𝓝 (mPoint 0) :=
    ((isClopen_yes q).isOpen.preimage continuous_subtypeVal).mem_nhds hq
  obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.1 hn
  have hy := hn (hf n (truncate_mem_cyl (point 0) (f := f n) (Finset.Subset.refl _)))
  exact hqf (mem_iUnion.2 ⟨n, hy.2⟩)

/-- The full space is not first countable, since Michael's subspace is not. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Space := by
  intro h
  let := h
  exact michael_not_firstCountableTopology
    (firstCountableTopology_induced Michael Space Subtype.val)

end TopologyByExample.BingExampleG
