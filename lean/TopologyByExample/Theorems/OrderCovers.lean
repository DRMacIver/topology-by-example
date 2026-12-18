/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Covers by principal filters on the Khalimsky line

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set Topology

namespace TopologyByExample

/-- Restrict a locally finite family of principal filters along each subspace inclusion.
Each surviving point still has a least open neighbourhood. -/
theorem hereditarilyParacompact_of_locallyFinite_cones {X : Type*} [PartialOrder X]
    [TopologicalSpace X] [Topology.IsUpperSet X] (h : LocallyFinite (Ici : X → Set X)) :
    HereditarilyParacompactSpace X := by
  refine ⟨fun S ↦ ⟨fun α U ho hc ↦ ?_⟩⟩
  let f : S → X := Subtype.val
  refine ⟨S, fun x ↦ f ⁻¹' Ici (f x), fun x ↦ ?_, ?_, ?_, fun x ↦ ?_⟩
  · exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici (f x))).preimage
      continuous_subtypeVal
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, self_mem_Ici⟩
  · exact (h.comp_injective (g := f) Subtype.val_injective).preimage_continuous
      continuous_subtypeVal
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x)
    obtain ⟨V, hV, he⟩ := isOpen_induced_iff.mp (ho i)
    rw [← he] at hi
    refine ⟨i, ?_⟩
    rw [← he]
    exact fun y hy ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hV hy hi

namespace KhalimskyLine

/-- Each principal filter meets only those with centres at most two units away. -/
theorem hereditarilyParacompact : HereditarilyParacompactSpace KhalimskyLine := by
  apply hereditarilyParacompact_of_locallyFinite_cones
  intro x
  refine ⟨Ici x, (isOpen_Ici x).mem_nhds self_mem_Ici, ?_⟩
  have : {y : KhalimskyLine | (Ici y ∩ Ici x).Nonempty} ⊆
      toInt ⁻¹' Icc (x.toInt - 2) (x.toInt + 2) := by
    rintro y ⟨z, hy, hx⟩
    have := toInt_sub_le_of_mem_Ici hx
    have := toInt_sub_le_of_mem_Ici hy
    simp only [abs_le] at *
    exact ⟨by omega, by omega⟩
  exact ((Set.finite_Icc _ _).preimage toInt_injective.injOn).subset this

/-- Use just the principal filters at even integers. No point lies in three of them. -/
theorem dimAtMostOne : DimAtMostOneSpace KhalimskyLine := by
  refine ⟨fun m U ho hc ↦ ?_⟩
  have h (x : KhalimskyLine) : ∃ i, x ∈ U i := mem_iUnion.mp (hc.symm ▸ mem_univ x)
  choose l hl using h
  let V (i : Fin m) := ⋃ x : KhalimskyLine, ⋃ (_ : x.toInt % 2 = 0 ∧ l x = i), Ici x
  refine ⟨V, fun _ ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ isOpen_Ici x,
    fun i y hy ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨x, ⟨_, rfl⟩, hx⟩ := mem_iUnion₂.mp hy
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (ho _) hx (hl x)
  · let y : KhalimskyLine := ⟨x.toInt - x.toInt % 2⟩
    refine mem_iUnion.mpr ⟨l y, mem_iUnion₂.mpr ⟨y, ⟨?_, rfl⟩, ?_⟩⟩
    · dsimp [y]; omega
    rw [mem_Ici]
    dsimp [y]
    omega
  · let a : KhalimskyLine := ⟨x.toInt - x.toInt % 2⟩
    let b : KhalimskyLine := ⟨x.toInt + x.toInt % 2⟩
    have hsub : {i | x ∈ V i} ⊆ {l a, l b} := by
      intro i hi
      obtain ⟨y, ⟨he, rfl⟩, hy⟩ := mem_iUnion₂.mp hi
      rw [mem_Ici] at hy
      have : y = a ∨ y = b := by
        simp only [KhalimskyLine.ext_iff, a, b]
        omega
      rcases this with rfl | rfl <;> simp
    exact (ncard_le_ncard hsub).trans ((ncard_insert_le _ _).trans (by simp))

end KhalimskyLine
end TopologyByExample
