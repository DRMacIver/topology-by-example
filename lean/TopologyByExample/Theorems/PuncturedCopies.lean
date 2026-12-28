/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaJordan
public import TopologyByExample.Theorems.SelectionImages
public import TopologyByExample.Theorems.DeltaSelection
public import TopologyByExample.Theorems.LindelofPowers

/-!
# Removing one point from each of countably many copies

The γ-property passes to the sum of the punctured copies when the
deleted graph is a Gδ. The countable power contains a closed copy of
the complement of the punctures if the original space is Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

open SelectionPrinciples

/-- The γ-property passes to complements of countable intersections of open sets. -/
theorem SelectionPrinciples.OmegaGamma.of_isGδ_compl {X : Type*} [TopologicalSpace X]
    (h : OmegaGamma X) {s : Set X} (hs : IsGδ sᶜ) : OmegaGamma s := by
  obtain ⟨U, ho, he⟩ := hs.eq_iInter_nat
  let F (n : ℕ) := ⋃ i ≤ n, (U i)ᶜ
  have hc (n : ℕ) : IsClosed (F n) :=
    (finite_Iic n).isClosed_biUnion fun i _ ↦ (ho i).isClosed_compl
  have hsub (n : ℕ) : F n ⊆ s := by
    intro x hx
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hx
    by_contra hxs
    have hx' : x ∈ sᶜ := hxs
    rw [he] at hx'
    exact hi (mem_iInter.mp hx' i)
  let A (n : ℕ) : Set s := Subtype.val ⁻¹' F n
  have hm : Monotone A := fun _ _ hnm ↦ preimage_mono (iUnion₂_mono'
    fun i hi ↦ ⟨i, hi.trans hnm, Subset.rfl⟩)
  have hu : ⋃ n, A n = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x.val ∉ ⋂ i, U i := by rw [← he]; exact not_not.mpr x.property
    rw [mem_iInter] at hx
    obtain ⟨i, hi⟩ := not_forall.mp hx
    exact mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨i, le_rfl, hi⟩⟩
  apply OmegaGamma.of_monotone hm hu
  intro n
  have hf : IsInducing (fun z : A n ↦ z.val.val) :=
    IsInducing.subtypeVal.comp IsInducing.subtypeVal
  have hr : range (fun z : A n ↦ z.val.val) = F n :=
    Subset.antisymm (range_subset_iff.mpr fun z ↦ z.property)
      fun x hx ↦ ⟨⟨⟨x, hsub n hx⟩, hx⟩, rfl⟩
  exact h.of_isInducing hf (hr.symm ▸ hc n)

namespace PuncturedCopies

variable {X : Type} [TopologicalSpace X] (d : ℕ → X)

/-- The sum in which the nth copy omits the nth designated point. -/
def carrier : Set (ℕ × X) := {p | p.2 ≠ d p.1}

/-- The sum with the relative topology. -/
abbrev Space := ↥(carrier d)

/-- A Gδ diagonal makes the deleted graph a Gδ. -/
theorem gamma (h : OmegaGamma X) (hg : IsGδ (Set.diagonal X)) : OmegaGamma (Space d) := by
  have hp : OmegaGamma (ℕ × X) :=
    h.of_countable_images (fun n x ↦ (n, x)) (fun _ ↦ continuous_const.prodMk continuous_id)
      fun p ↦ ⟨p.1, p.2, rfl⟩
  apply hp.of_isGδ_compl
  have hd : Continuous d := continuous_of_discreteTopology
  have he : (carrier d)ᶜ = (fun p : ℕ × X ↦ (p.2, d p.1)) ⁻¹' Set.diagonal X := by
    ext p
    exact not_not
  rw [he]
  exact hg.preimage (continuous_snd.prodMk (hd.comp continuous_fst))
/-- The points omitted nowhere form a continuous image of a closed
subspace of the countable power. -/
theorem complement [T2Space X] (h : PowerfullyLindelof (Space d)) :
    IsLindelof (range d)ᶜ := by
  let a (i : ℕ) (z : ℕ → Space d) := (z i).val.1
  let f (i : ℕ) (z : ℕ → Space d) := (z i).val.2
  have ha (i : ℕ) : Continuous (a i) :=
    (continuous_subtypeVal.comp (continuous_apply i)).fst
  have hf (i : ℕ) : Continuous (f i) :=
    (continuous_subtypeVal.comp (continuous_apply i)).snd
  let W := ⋂ i : ℕ, {z | a i z = i} ∩ {z | f i z = f 0 z}
  have hc : IsClosed W := isClosed_iInter fun i ↦
    (isClosed_eq (ha i) continuous_const).inter (isClosed_eq (hf i) (hf 0))
  have he : f 0 '' W = (range d)ᶜ := by
    refine Subset.antisymm ?_ fun x hx ↦ ?_
    · rintro _ ⟨z, hz, rfl⟩ ⟨i, hi⟩
      obtain ⟨hai, hfi⟩ := mem_iInter.mp hz i
      apply (z i).property
      change f i z = d (a i z)
      exact hfi.trans (hi.symm.trans (congrArg d hai.symm))
    exact ⟨fun i ↦ ⟨(i, x), fun hi ↦ hx ⟨i, hi.symm⟩⟩,
      mem_iInter.mpr fun i ↦ ⟨rfl, rfl⟩, rfl⟩
  rw [← he]
  exact hc.isLindelof.image (hf 0)

end PuncturedCopies

end TopologyByExample
