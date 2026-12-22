/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle019
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Products with countable and countably tight spaces

The complete-normality argument adapts the proof of Katětov's theorem in
`TopologyByExample.Theorems.Katetov`, originally written by Claude (Anthropic's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable union of copies of a Lindelöf space is Lindelöf. -/
theorem lindelof_prod_countable [LindelofSpace X] [Countable Y] :
    LindelofSpace (X × Y) := by
  have he : (univ : Set (X × Y)) = ⋃ y : Y, range (fun x : X ↦ (x, y)) := by
    exact Subset.antisymm (fun p _ ↦ mem_iUnion.mpr ⟨p.2, p.1, rfl⟩) (subset_univ _)
  constructor
  rw [he]
  exact isLindelof_iUnion fun y ↦ isLindelof_range (continuous_id.prodMk continuous_const)

/-- A set missing the exceptional point in its closure is countable. -/
private theorem countable_trace [LindelofSpace X] [AlmostDiscreteSpace X]
    [CountablyTightSpace X] (x : X) (A : Set X) (hi : IsOpen ({x} : Set X) → A ⊆ {x}) :
    ∃ B ⊆ A, B.Countable ∧ ∀ U ∈ 𝓝 x, (U ∩ A).Nonempty → (U ∩ B).Nonempty := by
  by_cases h : x ∈ closure A
  · obtain ⟨B, hb, hc, hm⟩ := CountablyTightSpace.out A x h
    exact ⟨B, hb, hc, fun U hu _ ↦ mem_closure_iff_nhds.mp hm U hu⟩
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  by_cases hx : x = p
  · subst x
    have hd : IsDiscrete (closure A) := by
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦ ?_
      exact ⟨_, hp y (fun he ↦ h (he ▸ hy)), inter_eq_left.mpr (singleton_subset_iff.mpr hy)⟩
    have hc := isClosed_closure.isLindelof.countable_of_isDiscrete hd
    exact ⟨A, Subset.rfl, hc.mono subset_closure, fun _ _ ht ↦ ht⟩
  exact ⟨A, Subset.rfl, (countable_singleton _).mono (hi (hp x hx)), fun _ _ h ↦ h⟩

/-- Countable tightness is preserved on taking a product of an almost discrete
Lindelöf countably tight space with a countable space. -/
theorem countablyTight_almostDiscrete_prod_countable [AlmostDiscreteSpace X] [LindelofSpace X]
    [CountablyTightSpace X] [Countable Y] : CountablyTightSpace (X × Y) := by
  refine ⟨fun A p hp ↦ ?_⟩
  classical
  let N : Set X := if IsOpen ({p.1} : Set X) then {p.1} else univ
  have hn : N ∈ 𝓝 p.1 := by
    unfold N
    split
    · exact IsOpen.mem_nhds (by assumption) rfl
    · exact univ_mem
  choose B hb hc hm using fun y : Y ↦ countable_trace p.1 {x ∈ N | (x, y) ∈ A}
    (fun ho x hx ↦ by simpa [N, ho] using hx.1)
  let C := ⋃ y : Y, (fun x : X ↦ (x, y)) '' B y
  have hs : C ⊆ A := iUnion_subset fun y ↦ image_subset_iff.mpr fun x hx ↦ (hb y hx).2
  refine ⟨C, hs, countable_iUnion fun y ↦ (hc y).image _, mem_closure_iff_nhds.mpr ?_⟩
  intro W hw
  rw [nhds_prod_eq] at hw
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_prod_iff.mp hw
  obtain ⟨⟨x,y⟩, ⟨hx, hy⟩, hxy⟩ := mem_closure_iff_nhds.mp hp ((U ∩ N) ×ˢ V)
    (prod_mem_nhds (inter_mem hu hn) hv)
  obtain ⟨z, hz, hB⟩ := hm y U hu ⟨x, hx.1, hx.2, hxy⟩
  exact ⟨(z,y), hsub ⟨hz, hy⟩, mem_iUnion.mpr ⟨y, z, hB, rfl⟩⟩

/-- A countable set accumulating outside itself in the second factor suffices
for Katětov's obstruction to complete normality. -/
theorem not_completelyNormal_prod_countablyTight [T1Space Y] [CountablyTightSpace Y]
    (hX : ¬PerfectlyNormalSpace X) (hY : ¬DiscreteTopology Y) :
    ¬CompletelyNormalSpace (X × Y) := by
  intro h
  obtain ⟨y, hy⟩ : ∃ y : Y, ¬IsOpen ({y} : Set Y) := by
    simpa only [discreteTopology_iff_isOpen_singleton, not_forall] using hY
  have hcl : y ∈ closure ({y}ᶜ : Set Y) := by
    rw [mem_closure_iff_nhdsWithin_neBot, neBot_iff]
    exact mt (isOpen_singleton_iff_punctured_nhds y).mpr hy
  obtain ⟨C, hs, hc, hm⟩ := CountablyTightSpace.out _ _ hcl
  have : Nonempty Y := ⟨y⟩
  have := completelyNormalSpace_of_completelyNormalSpace_prod_left (X := X) (Y := Y)
  apply hX
  refine { closed_gdelta := fun F hF ↦ ?_ }
  have h₁ : Disjoint (closure (Fᶜ ×ˢ {y})) (F ×ˢ C) := by
    rw [closure_prod_eq, closure_singleton]
    exact disjoint_left.2 fun p hpA hpB ↦ hs hpB.2 hpA.2
  have h₂ : Disjoint (Fᶜ ×ˢ {y}) (closure (F ×ˢ C)) := by
    rw [closure_prod_eq, hF.closure_eq]
    exact disjoint_left.2 fun p hpA hpB ↦ hpA.1 hpB.1
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal h₁ h₂)
  have he : F = ⋂ z ∈ C, {x : X | (x, z) ∈ V} := by
    ext x
    refine ⟨fun hx ↦ mem_iInter₂.mpr fun z hz ↦ hBV ⟨hx, hz⟩, fun hh ↦ ?_⟩
    by_contra hn
    have ho := hU.preimage ((continuous_const (y := x)).prodMk continuous_id)
    obtain ⟨z, hz, hzC⟩ := mem_closure_iff.mp hm _ ho (hAU ⟨hn, rfl⟩)
    exact disjoint_left.mp hUV hz (mem_iInter₂.mp hh z hzC)
  rw [he]
  exact IsGδ.biInter_of_isOpen hc fun z _ ↦ hV.preimage
    (continuous_id.prodMk (continuous_const (y := z)))

end TopologyByExample
