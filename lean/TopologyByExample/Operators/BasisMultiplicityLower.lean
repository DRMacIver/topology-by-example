/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.FiniteLowerCore
import Mathlib.Tactic.TypeStar

/-!
# Pointwise bounds on bases of lower Vietoris hyperspaces

A finite set meets only finitely many members of a point-finite family
and only countably many members of a point-countable family. Finite
intersections of hit sets preserve these bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteLower

open BasisMultiplicity

variable {X : Type*}

private def basic (B : Set (Set X)) : Set (Set (FiniteLower X)) :=
  sInter '' {F | F.Finite ∧ F ⊆ hit '' B}

private theorem basic_subset {B : Set (Set X)} (A : FiniteLower X) :
    {V ∈ basic B | A ∈ V} ⊆ sInter '' {F | F.Finite ∧
      F ⊆ hit '' (⋃ x ∈ A.val, {U ∈ B | x ∈ U})} := by
  rintro _ ⟨⟨F, ⟨hf, hs⟩, rfl⟩, ha⟩
  refine ⟨F, ⟨hf, fun W hw ↦ ?_⟩, rfl⟩
  obtain ⟨V, hv, rfl⟩ := hs hw
  obtain ⟨x, hx, hxv⟩ := mem_sInter.mp ha _ hw
  exact ⟨V, mem_iUnion₂.mpr ⟨x, hx, hv, hxv⟩, rfl⟩

private theorem finite_basic {B : Set (Set X)}
    (hf : ∀ x : X, {U ∈ B | x ∈ U}.Finite) (A : FiniteLower X) :
    {V ∈ basic B | A ∈ V}.Finite := by
  have hs := (A.val.finite_toSet.biUnion (t := fun x ↦ {U ∈ B | x ∈ U}) fun x _ ↦ hf x).image hit
  refine (hs.powerset.image sInter).subset ((basic_subset A).trans ?_)
  exact image_mono (fun _ h ↦ h.2)

variable [TopologicalSpace X]

/-- A point-finite basis is equivalent to one on the finite lower hyperspace. -/
theorem pointFinite_iff : HasPointFiniteBase (FiniteLower X) ↔ HasPointFiniteBase X := by
  refine ⟨fun h ↦ pointFinite.mpr ((pointFinite.mp h).of_isInducing embedding.isInducing), ?_⟩
  rintro ⟨B, hb, hf⟩
  exact ⟨basic B, isTopologicalBasis_of_subbasis (generateFrom_hits hb), finite_basic hf⟩

/-- A point-countable basis is equivalent to one on the finite lower hyperspace. -/
theorem pointCountable_iff : HasPointCountableBase (FiniteLower X) ↔ HasPointCountableBase X := by
  refine ⟨fun h ↦ pointCountable.mpr ((pointCountable.mp h).of_isInducing embedding.isInducing), ?_⟩
  rintro ⟨B, hb, hc⟩
  refine ⟨basic B, isTopologicalBasis_of_subbasis (generateFrom_hits hb), fun A ↦ ?_⟩
  have hs := (A.val.finite_toSet.countable.biUnion
    (t := fun x _ ↦ {U ∈ B | x ∈ U}) fun x _ ↦ hc x).image hit
  exact ((countable_ofPred_finite_subset hs).image sInter).mono (basic_subset A)

/-- A σ-point-finite basis is equivalent to one on the finite lower hyperspace. -/
theorem sigmaPointFinite_iff :
    HasSigmaPointFiniteBase (FiniteLower X) ↔ HasSigmaPointFiniteBase X := by
  classical
  refine ⟨fun h ↦ sigmaPointFinite.mpr
    ((sigmaPointFinite.mp h).of_isInducing embedding.isInducing), ?_⟩
  rintro ⟨B, hb, hf⟩
  let C (s : Finset ℕ) := ⋃ n ∈ s, B n
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset ℕ)
  refine ⟨fun n ↦ basic (C (e n)), ?_, fun n ↦ finite_basic fun x ↦ ?_⟩
  · have heq : (⋃ n, basic (C (e n))) = basic (⋃ n, B n) := by
      ext V
      constructor
      · intro h
        obtain ⟨n, F, ⟨hF, hs⟩, rfl⟩ := mem_iUnion.mp h
        exact ⟨F, ⟨hF, hs.trans (image_mono
          (iUnion₂_subset fun i _ ↦ subset_iUnion B i))⟩, rfl⟩
      rintro ⟨F, ⟨hF, hs⟩, rfl⟩
      rw [image_iUnion] at hs
      obtain ⟨I, hI, h⟩ := finite_subset_iUnion hF hs
      obtain ⟨n, hn⟩ := he hI.toFinset
      refine mem_iUnion.mpr ⟨n, F, ⟨hF, h.trans ?_⟩, rfl⟩
      rw [hn]
      exact iUnion₂_subset fun i hi ↦ image_mono
        (subset_biUnion_of_mem (hI.mem_toFinset.mpr hi))
    rw [heq]
    exact isTopologicalBasis_of_subbasis (generateFrom_hits hb)
  · refine ((e n).finite_toSet.biUnion (t := fun i ↦ {U ∈ B i | x ∈ U})
      fun i _ ↦ hf i x).subset ?_
    intro U hu
    obtain ⟨i, hi, hU⟩ := mem_iUnion₂.mp hu.1
    exact mem_iUnion₂.mpr ⟨i, hi, hU, hu.2⟩

/-- Second countability of the lower Vietoris space also reflects to singletons. -/
theorem reflect_secondCountable [SecondCountableTopology (FiniteLower X)] :
    SecondCountableTopology X :=
  embedding.isInducing.secondCountableTopology

end TopologyByExample.FiniteLower
